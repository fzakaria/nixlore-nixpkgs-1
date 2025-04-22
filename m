From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cebra: init at 0.5.0
Date: Tue, 22 Apr 2025 20:29:35 +0000
Message-ID: <400673.rc2054821603@nixpkgs.nixlore.dev>
In-Reply-To: <400673.patch.01478bf46872@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev> <400673.patch.01478bf46872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673#discussion_r2054821603
X-GitHub-Login: NickCao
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

Why x86 linux only? prebuilt binaries?
