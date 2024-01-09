From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxycards: init at unstable-2023-03-11
Date: Tue, 09 Jan 2024 19:21:43 +0000
Message-ID: <279663.rc1446505989@nixpkgs.nixlore.dev>
In-Reply-To: <279663.rc1446425891@nixpkgs.nixlore.dev>
References: <279663@nixpkgs.nixlore.dev> <279663.rc1446425891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279663#discussion_r1446505989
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

**Thanks for the review!**

As for the License, I got the `MIT` license from the [Cargo.toml](https://github.com/BrookJeynes/oxycards/blob/main/Cargo.toml#L6).
