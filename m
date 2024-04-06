From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Sat, 06 Apr 2024 00:49:10 +0000
Message-ID: <301921.rc1554461156@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554421282@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554461156
X-GitHub-Login: superherointj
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

I did not see this message when I wrote that message. Would be good if you did not (prematurely) mark conversation as resolved and let the reviewer do that. Because it hides the message unless the reviewer clicks on it. In your mind, I understand your argument is reasonable to you, but the other person has to catch up. Consensus is reached not when you provide a sound argument, but when the other part has reached the same understanding. And then, marking resolved makes the most sense for the reviewer.

---

Yes, attributes are in a logical order in derivations following phases order. I did not refer to that. And I did say there are exceptions. Which was not the case. And you did correct me right. VSCode just happens to not be following that. As you noticed. What I was trying to say is that it is good to use alphabetical order whenever possible in attrs/lists.
