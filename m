From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cebra: init at 0.5.0
Date: Tue, 22 Apr 2025 20:35:37 +0000
Message-ID: <400673.rc2054833180@nixpkgs.nixlore.dev>
In-Reply-To: <400673.rc2054821603@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev> <400673.rc2054821603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673#discussion_r2054833180
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cebra/default.nix b/pkgs/development/python-modules/cebra/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/AdaptiveMotorControlLab/CEBRA/releases/tag/${version}";
> +    description = "Learnable latent embeddings for joint behavioral and neural analysis";
> +    homepage = "https://cebra.ai/";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.FKouhai ];
> +    platforms = [
> +      "x86_64-linux"

the user that requested the package specified x86_64 only, also this relies on pytorch which im not sure would work fine on arm or darwin architectures
