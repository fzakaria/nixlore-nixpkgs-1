From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trgui-ng: init at 1.4.0-unstable-2025-05-18
Date: Thu, 26 Jun 2025 22:05:21 +0000
Message-ID: <408232.rc2170114981@nixpkgs.nixlore.dev>
In-Reply-To: <408232.rc2169906879@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev> <408232.rc2169906879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232#discussion_r2170114981
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = "src-tauri";
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "-s"
> +        "frontend"

No I'm okay waiting for a tagged release afterwards, it's just that there hasn't been one including the fix to the `git` (and `.git` directory) dependency yet.
