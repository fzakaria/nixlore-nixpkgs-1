From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add missing nvidia device group name
Date: Tue, 30 Jul 2024 17:01:53 +0000
Message-ID: <331125.rc1697296148@nixpkgs.nixlore.dev>
In-Reply-To: <331125.patch.e2f49f68903a@nixpkgs.nixlore.dev>
References: <331125@nixpkgs.nixlore.dev> <331125.patch.e2f49f68903a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331125#discussion_r1697296148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -216,6 +216,7 @@ in
>              "char-nvidiactl"
>              "char-nvidia-caps"
>              "char-nvidia-uvm"
> +            "char-nvidia-frontend"

```suggestion
            "char-nvidiactl"
            "char-nvidia-caps"
            "char-nvidia-frontend"
            "char-nvidia-uvm"
```
