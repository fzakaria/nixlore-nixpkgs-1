From: "noahfraiture" <noahfraiture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 28 Jun 2025 19:02:06 +0000
Message-ID: <363992.c3015985841@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-3015985841
X-GitHub-Login: noahfraiture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pr will still be able to be used in flakes via:
> 
> ```
> inputs = {
>    zen-browser = "github:eveeifyeve/nixpkgs/zen-browser";
> };
> ```
> 
> I will try to update this pr but can't guarantee it will be updated to latest.

Hey stupid question but I can't find the answer. How to use that PR ? I tried to use directly `inputs.zen` in packages of `inputs.zen.packages...` but nothing seems to work.
