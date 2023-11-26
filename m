From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Sun, 26 Nov 2023 21:27:08 +0000
Message-ID: <270121.c1826901749@nixpkgs.nixlore.dev>
In-Reply-To: <270121@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#issuecomment-1826901749
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just move the package to avoid having the name variable, then? The name variable is used to name the binary. If it's not present, and we don't manually move the binary, the name will become spacedrive-0.1.4.

[https://github.com/NixOS/nixpkgs/blob/5689f242a1532ee4281e64fa98170db18ce6d234/doc/build-helpers/images/appimagetools.section.md](https://github.com/NixOS/nixpkgs/blob/5689f242a1532ee4281e64fa98170db18ce6d234/doc/build-helpers/images/appimagetools.section.md)
