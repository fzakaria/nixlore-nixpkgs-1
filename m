From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: Github copilot bumps
Date: Thu, 14 Mar 2024 15:22:53 +0000
Message-ID: <294690.rc1525072846@nixpkgs.nixlore.dev>
In-Reply-To: <294690.rc1524713583@nixpkgs.nixlore.dev>
References: <294690@nixpkgs.nixlore.dev> <294690.rc1524713583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294690#discussion_r1525072846
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1802,7 +1802,7 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot-chat";
> -          version = "0.12.2024013003"; # latest version compatible with vscode 1.86
> +          version = "0.14.2024030801"; # compatible with vscode >= 1.87

That's fine. Thanks for helping! I actually have another issue when I switch back to the nixpkgs commit before the update anyway. (This time the extension is marked as compatible, but it fails when starting.) But I can live without it. I feel like Microsoft doesn't do a good job at advertising which versions of extensions are compatible with which version of VS Code. They have this information somewhere, but they don't really expose it, as they just assume that everyone is installing their extensions directly within VS Code. This makes our life as packagers more difficult.
