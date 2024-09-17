From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland (with environment.noXlibs)
Date: Tue, 17 Sep 2024 14:07:42 +0000
Message-ID: <328397.c2355941018@nixpkgs.nixlore.dev>
In-Reply-To: <328397@nixpkgs.nixlore.dev>
References: <328397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328397#issuecomment-2355941018
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, thats on purpose and won't be fixed. If you require wayland to be built, then noXlibs is not for you. Packages that require wayland need an overlay to have the optional dependency be removed. If it cannot be removed, the package is incompatible with noXlibs.


I would be okay with that, if it weren't for the option collision. As I already explained, I think, using those options in combination is a common use case.
