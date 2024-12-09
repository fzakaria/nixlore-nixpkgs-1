From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Mon, 09 Dec 2024 09:00:29 +0000
Message-ID: <363152.c2527318195@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2527318195
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> I tried modifying my home-manager into:
> 
> ```
> ((blender.override { cudaSupport = true; }).withPackages (pyPkgs:
>  with pyPkgs; [
>    diffusers
>  ]))
> ```
> 
> but it did not install blender at all.

@amarshall  This is building  blender-wrapped, what the heck? I suggest we fix this. It should build blender so the Icon also works.
