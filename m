From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Fri, 13 Dec 2024 20:02:07 +0000
Message-ID: <279994.r2503155001@nixpkgs.nixlore.dev>
In-Reply-To: <279994@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#pullrequestreview-2503155001
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another look and I don't think I like it. The `isoImage.bootContents` seems redundant given there's already `isoImage.contents` and this change also doesn't handle the syslinux menu.
I think something like [this](https://github.com/NixOS/nixpkgs/pull/292357) but which also handles the syslinux part would be a right way and would also allow replacing all entries and not just adding extra stuff. It won't be easy though...
