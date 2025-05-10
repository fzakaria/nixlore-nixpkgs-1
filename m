From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 135.0.1 -> 136.0; 128.7.0esr -> 128.8.0esr
Date: Sat, 10 May 2025 15:11:47 +0000
Message-ID: <386854.c2868957504@nixpkgs.nixlore.dev>
In-Reply-To: <386854@nixpkgs.nixlore.dev>
References: <386854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386854#issuecomment-2868957504
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is how I've been building with icu76:
> 
> ```
>     postPatch = prevAttrs.postPatch + ''
>       sed -i 's/icu-i18n/icu-uc &/' js/moz.configure
>     '';
> ```
> 
> I have been building it like this (almost) daily for the last 33 days without issues.

cc @mweinelt for a workaround to the issue :3
