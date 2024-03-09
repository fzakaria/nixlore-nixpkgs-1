From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Sat, 09 Mar 2024 00:22:20 +0000
Message-ID: <273556.c1986594523@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-1986594523
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using the NixOS options it would be:

```nix
services.ollama = {
  enable = true;
  acceleration = "cuda"; # or "rocm"
};
```
