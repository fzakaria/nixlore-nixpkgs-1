From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Fri, 17 Jan 2025 22:39:26 +0000
Message-ID: <330190.c2599326174@nixpkgs.nixlore.dev>
In-Reply-To: <330190@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#issuecomment-2599326174
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add
> 
> ```nix
> passthru = {
>   tests = {
>     withIfcSupport = freecad.override { ifcSupport = true; };
>   };
> };
> ```

The point is just to compile it once with ifc support during the test phase?
