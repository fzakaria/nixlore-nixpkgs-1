From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gpu-rir: init at 0-unstable-2025-01-20
Date: Fri, 02 May 2025 13:05:20 +0000
Message-ID: <403598.rc2071584461@nixpkgs.nixlore.dev>
In-Reply-To: <403598.rc2071581137@nixpkgs.nixlore.dev>
References: <403598@nixpkgs.nixlore.dev> <403598.rc2071581137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403598#discussion_r2071584461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpu-rir/default.nix b/pkgs/development/python-modules/gpu-rir/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Python library for Room Impulse Response (RIR) simulation with GPU acceleration";
> +    homepage = "https://github.com/DavidDiazGuerra/gpuRIR";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    broken = !config.cudaSupport;

You are right. Removed.
