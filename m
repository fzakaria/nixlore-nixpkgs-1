From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Still laggy on nixos
Date: Thu, 06 Feb 2025 06:23:42 +0000
Message-ID: <378829.c2638943702@nixpkgs.nixlore.dev>
In-Reply-To: <378829@nixpkgs.nixlore.dev>
References: <378829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378829#issuecomment-2638943702
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to open my Vencord settings to check my version and was met with this:
> 
> `...`
> 
> Additionally, opening 'vesktop settings' seems to crash the application. ...
@aria-dos 


I can reproduce this when using `withVencord` but vesktop works fine (although laggy)

release notes for `1.5.5` include:
> Fixed some performance issues caused by a recent Discord update

https://github.com/Vencord/Vesktop/releases/tag/v1.5.5

I will submit a PR to update the package and link it here
