From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Fri, 17 Nov 2023 04:06:07 +0000
Message-ID: <267758.rc1396682312@nixpkgs.nixlore.dev>
In-Reply-To: <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1396682312
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/AdaCore/e3-core/releases/tag/v${version}";
> +    homepage = "https://github.com/AdaCore/e3-core/";
> +    description = "Core framework for developing portable automated build systems";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ atalii ];
> +    mainProgram = "e3";
> +

```suggestion
```
