From: "Joseph-DiGiovanni" <Joseph-DiGiovanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: Always store cookies/data toggle missing
Date: Thu, 06 Mar 2025 12:27:42 +0000
Message-ID: <387506.c2703708461@nixpkgs.nixlore.dev>
In-Reply-To: <387506@nixpkgs.nixlore.dev>
References: <387506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387506#issuecomment-2703708461
X-GitHub-Login: Joseph-DiGiovanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe so. The gitlab source has the [patch](https://codeberg.org/librewolf/source/commits/branch/main/patches/ui-patches/allow_cookies_for_site.patch) as long as 2 years ago and it isn't in the unstable packages either. 

There are a bunch of inconsistencies in general,  such as firefox labs not being renamed to experimental features, which I think is safe to assume that is also not a new change. The top right hamburger menu is also slightly different even between the same version of librewolf and librewolf-unwrapped. Unwrapped has the "sync and save data" option at the top while the normal and binary package don't.
