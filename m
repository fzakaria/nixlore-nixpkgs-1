From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Fri, 29 Dec 2023 20:59:55 +0000
Message-ID: <277597.rc1438409369@nixpkgs.nixlore.dev>
In-Reply-To: <277597.patch.6d1b499c70e4@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.patch.6d1b499c70e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438409369
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "Show uncommitted, untracked and unpushed changes for multiple Git repos";
> +    downloadPage = "https://github.com/fboender/multi-git-status/releases/tag/${version}";
> +    homepage = "https://github.com/fboender/multi-git-status";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.getpsyched ];
> +    platforms = platforms.all;
> +    sourceProvenance = [ sourceTypes.fromSource ];

```suggestion
```
It's default.
