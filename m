From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Fri, 21 Mar 2025 05:50:00 +0000
Message-ID: <391587.rc2006891023@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r2006891023
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pythonImportsCheck = [ "git_of_theseus" ];
> +
> +  meta = with lib; {
> +    description = "Analyze how a Git repo grows over time";
> +    homepage = "https://github.com/erikbern/git-of-theseus";
> +    license = licenses.apsl20;
> +    maintainers = with maintainers; [ fzakaria ];

with lib.maintainers;
