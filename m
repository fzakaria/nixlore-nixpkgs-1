From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-passbolt-cli: init at 0.3.1
Date: Wed, 17 Apr 2024 17:43:01 +0000
Message-ID: <304480.rc1569228473@nixpkgs.nixlore.dev>
In-Reply-To: <304480.rc1569207051@nixpkgs.nixlore.dev>
References: <304480@nixpkgs.nixlore.dev> <304480.rc1569207051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304480#discussion_r1569228473
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      --zsh <($out/bin/passbolt completion zsh)
> +
> +    export tmpDir=$(mktemp -d)
> +    cd $tmpDir && mkdir man && $out/bin/passbolt gendoc --type man && installManPage man/*
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI tool to interact with Passbolt, an Open source Password Manager for teams";

Dunno, I was taking the text from https://github.com/passbolt/go-passbolt-cli. Do you think we should "fix" the grammar?
