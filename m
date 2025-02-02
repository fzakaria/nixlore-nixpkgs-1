From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Sun, 02 Feb 2025 20:47:31 +0000
Message-ID: <378111.rc1938576531@nixpkgs.nixlore.dev>
In-Reply-To: <378111.rc1938573671@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.rc1938573671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938576531
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  meta = {
> +    description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
> +    homepage = "https://github.com/block/goose";
> +    mainProgram = "goose";
> +    license = with lib.licenses; [
> +      asl20
> +      unfree

That's a tough question -- do services downloaded at runtime count against the main license? (tokenizer.json is downloaded and run but not linked into the code, so I'm not sure even a GPL'ed download would be enough to affect the base license.)

Goose is itself asl2 so I would mark it with the one license.
