From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] of-dl: init at 1.7.83
Date: Tue, 27 Oct 2026 16:05:57 +0000
Message-ID: <355262.rc4391077555@nixpkgs.nixlore.dev>
In-Reply-To: <355262.patch.c3ee9d950bf4@nixpkgs.nixlore.dev>
References: <355262@nixpkgs.nixlore.dev> <355262.patch.c3ee9d950bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355262#discussion_r4391077555
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/of/of-dl/package.nix b/pkgs/by-name/of/of-dl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +buildDotnetModule rec {
> +  pname = "of-dl";
> +  version = "1.7.83";
> +
> +  src = fetchFromGitHub {
> +    owner = "sim0n00ps";
> +    repo = "OF-DL";

Seems to no longer exists: https://github.com/sim0n00ps?tab=repositories
