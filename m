From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] WIP Add teamtalk5
Date: Sun, 26 Jan 2025 02:06:06 +0000
Message-ID: <376817.rc1929642304@nixpkgs.nixlore.dev>
In-Reply-To: <376817.r2574119373@nixpkgs.nixlore.dev>
References: <376817@nixpkgs.nixlore.dev> <376817.r2574119373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376817#discussion_r1929642304
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamtalk5/package.nix b/pkgs/by-name/te/teamtalk5/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +    # passthru.updateScript = lib.getExe (writeShellApplication {
> +    #   name = "teamtalk5-update-script"
> +    #   text = throw "TODO";
> +    # });
> +
> +    meta = {
> +      description = "TeamTalk 5 is a freeware conferencing system which allows multiple users to participate in audio and video conversations.";

```suggestion
      description = "Freeware video conferencing system";
```
