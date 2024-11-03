From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pik: init at 0.9.0
Date: Sun, 03 Nov 2024 10:57:39 +0000
Message-ID: <350269.rc1826954912@nixpkgs.nixlore.dev>
In-Reply-To: <350269.patch.7e59ed7f3200@nixpkgs.nixlore.dev>
References: <350269@nixpkgs.nixlore.dev> <350269.patch.7e59ed7f3200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350269#discussion_r1826954912
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pik/package.nix b/pkgs/by-name/pi/pik/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-a7mqtxZMJl8zR8oCfuGNAiT5MEAmNpbDLSgi8A6FfPA=";
> +
> +  passthru.tests.version = testers.testVersion { package = pik; };
> +
> +  meta = {
> +    description = "Process Interactive Kill";

```suggestion
    description = "Interactive process killer";
```
