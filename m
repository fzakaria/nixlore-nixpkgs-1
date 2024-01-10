From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxycards: init at unstable-2023-03-11
Date: Wed, 10 Jan 2024 10:35:31 +0000
Message-ID: <279663.rc1447186929@nixpkgs.nixlore.dev>
In-Reply-To: <279663.rc1446425891@nixpkgs.nixlore.dev>
References: <279663@nixpkgs.nixlore.dev> <279663.rc1446425891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279663#discussion_r1447186929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxycards/package.nix b/pkgs/by-name/ox/oxycards/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoHash = "sha256-0mA5OAWL8pNP3riu2lBmmvMtYIBJH6eNX3Ibp5ikNj4=";
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    description = "Oxycards is a quiz card application built within the terminal";
> +    homepage = "https://github.com/BrookJeynes/oxycards";
> +    license = licenses.mit;

I might open a PR upstream suggesting the addition of a `LICENSE` file.
