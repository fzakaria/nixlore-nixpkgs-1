From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 15:16:48 +0000
Message-ID: <302272.rc1554995118@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.bb9b157eb7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554995118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/midea-beautiful-air/default.nix b/pkgs/development/python-modules/midea-beautiful-air/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [ "midea_beautiful" ];
> +
> +  meta = with lib; {
> +    description = "Python client for accessing Midea air conditioners and dehumidifiers (Midea, Comfee, Inventor EVO) via local network";
> +    homepage = "https://github.com/nbogojevic/midea-beautiful-air";
> +    changelog = "https://github.com/nbogojevic/midea-beautiful-air/releases/tag/v${version}";
> +    maintainers = with maintainers; [ k900 ];

```suggestion
    maintainers = with maintainers; [ k900 ];
    mainProgram = "midea-beautiful-air-cli";
```
