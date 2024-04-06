From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Sat, 06 Apr 2024 01:02:00 +0000
Message-ID: <301921.rc1554464751@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554421282@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554464751
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3210,7 +3211,27 @@ let
> [...]
> +          substituteInPlace extension.js \
> +            --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
> +        '';
> +
> +        meta = {
> +          description = "Real-time collaborative development for VS Code";
> +          homepage = "https://aka.ms/vsls-docs";
> +          changelog = "https://marketplace.visualstudio.com/items/MS-vsliveshare.vsliveshare/changelog";

Hi, sorry for unintentionally closing these without you getting to read them. I was incorrectly assuming that you were getting notifications for them and had seen them. For instance, I get an e-mail for each individual comment you make, which immediately shows up on my phone. I was also under this impression because there was a review I had responded to (which had not yet been marked as resolved) which you just didn't react to at all. So it was not clear that this was important.

I like to mark things as resolved once I've handled them, since not doing so has the possibility of producing situations where a reviewer will come in and comment on something I've done, I'll handle it, but they'll disappear and not respond further, making other reviewers less likely to touch the PR or merge it. This is quite annoying, I'm sure you'll appreciate.
