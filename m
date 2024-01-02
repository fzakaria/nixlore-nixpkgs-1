From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Tue, 02 Jan 2024 11:40:19 +0000
Message-ID: <277597.rc1439371897@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1439357009@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1439357009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1439371897
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Show uncommitted, untracked and unpushed changes for multiple Git repos";
> +    downloadPage = "https://github.com/fboender/multi-git-status/releases/tag/v${finalAttrs.version}";
> +    homepage = "https://github.com/fboender/multi-git-status";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.getpsyched ];
> +    mainProgram = finalAttrs.pname;

Ah, this should probably be mentioned [here](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram) since I always use the docs to see how/when to use specific attributes.
