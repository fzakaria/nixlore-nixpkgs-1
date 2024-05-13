From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.distributed: 2024.4.2 -> 2024.5.0
Date: Mon, 13 May 2024 13:44:03 +0000
Message-ID: <310551.c2107619159@nixpkgs.nixlore.dev>
In-Reply-To: <310551@nixpkgs.nixlore.dev>
References: <310551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310551#issuecomment-2107619159
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything now builds fine on all architectures except `devito` (which failure is addressed in a separate PR, seeking for someone to merge it).
I made an extensive use of `__darwinAllowLocalNetworking` to fix failing tests on darwin. I don't know if this is the appropriate solution or not, but at least it works.
