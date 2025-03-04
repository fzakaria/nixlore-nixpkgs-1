From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.angr: 9.2.141 -> 9.2.144
Date: Tue, 04 Mar 2025 09:35:24 +0000
Message-ID: <385864.c2696819569@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864#issuecomment-2696819569
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's _possible_, but we cannot have angr propagate a different unicorn version than the default in `python3Packages`, as that will cause unpredictable breakage elsewhere since python assumes a globally consistent environment.
