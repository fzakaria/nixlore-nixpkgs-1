From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 08:58:06 +0000
Message-ID: <318647.c2157758188@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2157758188
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This builds but I get a crash when running:
> 
> Same, and I have no idea what that error means. @erri120?

If you refer to https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2157147560 then that means the assembly `Microsoft.Extensions.DependencyInjection.dll` is either missing or the assembly loader couldn't find it. This can happen with funky build outputs and broken runtime paths. I'd suggest checking the output directory and see if `NexusMods.App.deps.json` exists and is valid.
