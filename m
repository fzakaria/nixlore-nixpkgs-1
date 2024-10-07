From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red: move from nodePackages
Date: Mon, 07 Oct 2024 13:47:00 +0000
Message-ID: <347018.rc1790262243@nixpkgs.nixlore.dev>
In-Reply-To: <347018.rc1789535198@nixpkgs.nixlore.dev>
References: <347018@nixpkgs.nixlore.dev> <347018.rc1789535198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347018#discussion_r1790262243
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/node-red/node-red/blob/${src.rev}/CHANGELOG.md";
> +    description = "Low-code programming for event-driven applications";
> +    homepage = "https://nodered.org/";
> +    license = lib.licenses.asl20;
> +    mainProgram = "node-red";
> +    maintainers = with lib.maintainers; [ ];

@dotlambda Sure, add me as a maintainer, will merge then
