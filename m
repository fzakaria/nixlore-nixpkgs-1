From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 16:12:00 +0000
Message-ID: <306767.c2079690110@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2079690110
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the project says its license is MIT but I'm not even sure it's legal.
> 
> 
> 
> It's obviously a derivative work of an unfree piece of software, so I don't really believe it can be MIT.
> 
> 
> 
> I think it's important for us because if we mark it as free, its source and binary will be stored and distributed on `cache.nixos.org`.
> 
> 
> 
> This might become a source of pain if Microsoft decides to sue the project in the future, similarly to `yuzu`.
> 
> 
> 
> EDIT: For reference, sm64 and shipwright upstream projects don't have a license (and I think it makes sense) and are therefore considered `unfree` by NixOS.
> 
> 

I am decidedly NOT a lawyer, but judging by the fact the repo contains reverse-engineered code that *still compiles to the original binary*, I think it would be easier to make the case that the repo contains the original developer's code and cannot be re-licensed under the MIT license by the reverse engineer. However, this is an upstream issue and for now we should follow what's written on the tin. 

Maybe add a generic unfree license in the mix of licenses so that it's  marked as unfree software with (possibly) FOSS parts?
