From: "taoi11" <taoi11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Fri, 22 Mar 2024 23:24:03 +0000
Message-ID: <273556.c2016112846@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-2016112846
X-GitHub-Login: taoi11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using the NixOS options it would be:
> 
> ```nix
> services.ollama = {
>   enable = true;
>   acceleration = "cuda"; # or "rocm"
> };
> ```

If I have a Nvida and AMD GPU in the same system.
Can Nix work with that ?
Would I be able to use cuda and rocm at the same time ?
