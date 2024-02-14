From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 19:46:13 +0000
Message-ID: <288644.rc1489979711@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1489979711
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/package.nix b/pkgs/by-name/zl/zluta/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  cargoHash = "sha256-gZdLThmaeWVJXoeG7fuusfacgH2RNTHrqm8W0kqkqOY=";
> +
> +  meta = with lib; {
> +    description = "ZLUDA - CUDA on Intel GPUs";
> +    homepage = "https://github.com/vosen/ZLUDA";
> +    license = licenses.mit;
> +    maintainers = [
> +      stdenv.lib.maintainers.errnoh

can use the top-level `lib`/no need for `stdenv`?
