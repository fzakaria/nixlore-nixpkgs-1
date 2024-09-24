From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 10:01:32 +0000
Message-ID: <341643.rc1773041330@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1772890947@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1772890947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1773041330
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  cmake,
> +  ninja,
> +  git,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "alive2";
> +  version = "unstable-2024-09-23";

done.
