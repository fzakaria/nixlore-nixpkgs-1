From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.busylight-for-humans: init at 0.32.0
Date: Mon, 15 Jul 2024 15:39:27 +0000
Message-ID: <307469.rc1678032642@nixpkgs.nixlore.dev>
In-Reply-To: <307469.patch.78df97642439@nixpkgs.nixlore.dev>
References: <307469@nixpkgs.nixlore.dev> <307469.patch.78df97642439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307469#discussion_r1678032642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  disabledTestPaths = [ "tests/test_pydantic_models.py" ];
> +
> +  pythonImportsCheck = [ "busylight" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/JnyJny/busylight";
> +    description = "Control USB connected presence lights from multiple vendors via the command-line or web API.";

missing mainProgram
