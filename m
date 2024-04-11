From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Thu, 11 Apr 2024 01:41:38 +0000
Message-ID: <271473.c2048785011@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-2048785011
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ius on "Exotic Nix Targets" pointed out that `elfutils` is marked broken on `pkgsStatic` (`elfutils` loads backends dynamically).
> 
> That might limit the scope of transition to packages that already assume dynamic linking, like `mesa`. Or there is a chance to make the dependency optional just for dynamic case.

technically, shouldn't it be possible for a statically linked library to call dlopen?
