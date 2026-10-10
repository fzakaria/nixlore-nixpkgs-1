From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Sat, 10 Oct 2026 20:54:01 +0000
Message-ID: <391587.rc4239171022@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r4239171022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pythonImportsCheck = [ "git_of_theseus" ];
> +
> +  meta = {
> +    description = "Analyze how a Git repo grows over time";
> +    homepage = "https://github.com/erikbern/git-of-theseus";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ fzakaria ];
> +    mainProgram = "git-of-theseus";

This binary doesn't exist:
```
❯ ls result/bin/
git-of-theseus-analyze  git-of-theseus-line-plot  git-of-theseus-stack-plot  git-of-theseus-survival-plot
```
