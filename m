From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dotbar: init at 0.3.0
Date: Sat, 10 May 2025 20:23:16 +0000
Message-ID: <405877.rc2083283258@nixpkgs.nixlore.dev>
In-Reply-To: <405877.patch.3f9dd53a32aa@nixpkgs.nixlore.dev>
References: <405877@nixpkgs.nixlore.dev> <405877.patch.3f9dd53a32aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405877#discussion_r2083283258
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -238,6 +238,26 @@ in
> [...]
>  
> +  dotbar = mkTmuxPlugin rec {
> +    pluginName = "dotbar";
> +    version = "0.3.0";
> +    src = fetchFromGitHub {
> +      owner = "vaaleyard";
> +      repo = "tmux-dotbar";
> +      tag = "${version}";

```suggestion
      tag = version;
```
