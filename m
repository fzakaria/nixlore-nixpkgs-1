From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hanko: init at 0.5.2
Date: Tue, 17 Dec 2024 21:51:41 +0000
Message-ID: <366005.rc1889273600@nixpkgs.nixlore.dev>
In-Reply-To: <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev> <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005#discussion_r1889273600
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    installShellCompletion assets/completions/hanko.bash
> +    installShellCompletion assets/completions/_hanko
> +    installShellCompletion assets/completions/hanko.fish
> +  '';
> +
> +  meta = with lib; {
> +    description = "Keeps your Git allowed signers file up to date with signing keys configured on software development platforms like GitHub and GitLab";

Descriptions should be short, concise phrases that fit into one sentence. More description text could always be put into `longDescription` instead.

```suggestion
    description = "Keeps your Git allowed signers file up to date";
```
