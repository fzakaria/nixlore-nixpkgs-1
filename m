From: "LennyPenny" <LennyPenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Tue, 06 Feb 2024 18:03:56 +0000
Message-ID: <263404.c1930486854@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1930486854
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos your entire system is always built from the same nixpkgs source at a certain commit (usually refrenced by their release tags like `nixos-23.11` or `nixpkgs-unstable`), hence the packages will always be in sync. 

There are ways you can use different packages from different nixpkgs versions, but resolving issues arising from that is up to the user. (i.e. using firefox from `nixpkgs-unstable` and firefoxpwa from `nixos-23.11` could obviously lead to problems)
