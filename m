From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:31:34 +0000
Message-ID: <318673.rc1635177775@nixpkgs.nixlore.dev>
In-Reply-To: <318673.rc1635155036@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.rc1635155036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635177775
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode-oss.nix b/pkgs/applications/editors/vscode/vscode-oss.nix
> @@ -0,0 +1,331 @@
> [...]
> +  );
> +
> +  outputs = [
> +    # Desktop version.
> +    "out"
> +
> +    # Remote extension host, for vscode remote development
> +    "reh"

> I would write those out, then the outputs are longer but it is easier to understand what they are. As a long term vscode user that fiddled a lot with remote extensions in nixos wsl, i have never seen this abbreviation before.

Could you suggest a new name? maybe "remote-extension-host" ?

I don't have strong opinion about this but personally I want to keep the name because there are same abbreviation in VSCodium community, and VSCode gulp task. (Yes, microsoft just named it `reh`)
