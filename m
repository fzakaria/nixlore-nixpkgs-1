From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.natqe.reload: init at 0.0.7
Date: Wed, 09 Apr 2025 18:54:02 +0000
Message-ID: <397366.rc2035946215@nixpkgs.nixlore.dev>
In-Reply-To: <397366.rc2035899123@nixpkgs.nixlore.dev>
References: <397366@nixpkgs.nixlore.dev> <397366.rc2035899123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397366#discussion_r2035946215
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/natqe.reload/default.nix b/pkgs/applications/editors/vscode/extensions/natqe.reload/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    version = "0.0.7";
> +    hash = "sha256-j0Dj7YiawhPAMHe8wk8Ph4vo26IneidoGJ4C9O7Z/64=";
> +  };
> +  meta = {
> +    description = "This extension will add reload button to status bar in the right-bottom of your VSCode editor.";
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=natqe.reload";
> +    homepage = "https://github.com/natqe/reload";
> +    license = lib.licenses.unfree;

> i thought if no License was provided it automatically is unfree.

I'm not aware of that, but thanks for opening the issue. I'll wait a bit before merging this, if this is OK for you.
