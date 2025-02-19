From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] icu: use upstream icu (again) on Darwin
Date: Wed, 19 Feb 2025 23:46:00 +0000
Message-ID: <383155.c2670028008@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155#issuecomment-2670028008
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the other commits from https://github.com/NixOS/nixpkgs/pull/360922 and switched Bun to use `install_name_tool`.
