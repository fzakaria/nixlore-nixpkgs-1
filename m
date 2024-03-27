From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Wed, 27 Mar 2024 05:56:39 +0000
Message-ID: <297294.c2022013179@nixpkgs.nixlore.dev>
In-Reply-To: <297294@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#issuecomment-2022013179
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *Note: I saw the notes on making a separate commit to add oneself to maintainers. I can do that if necessary, but I wasn't sure if maintainers can be empty? I can update this commit to either add myself as a package maintainer or remove the commented line. Besides that line, this PR is ready for review.*

You should add yourself directly within this PR, to make it easier to merge!
Just make sure to keep the 2 commits properly separated (one to add yourself as a maintainer, one for the package)

Nixpkgs manual says (on [maintainer section](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers)):
> *A list of the maintainers of this Nix expression. Maintainers are defined in [nixpkgs/maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice” in the same pull request, and reference maintainers with maintainers = with lib.maintainers; [ alice bob ].*
