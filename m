From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 05:38:56 +0000
Message-ID: <292144.rc1507039610@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1507039610
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -31,5 +31,6 @@ buildGoModule rec {
>      changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
>      license = licenses.asl20;
>      mainProgram = "chainsaw";
> +    maintainers = with maintainers; [ Sanskarzz ];

The line above should go into the "[kyverno-chainsaw: init at 0.1.6](https://github.com/NixOS/nixpkgs/pull/292144/commits/55b188754d79f106d4e8dab25e8a933e7cd407ef)" commit.

And [this commit](https://github.com/NixOS/nixpkgs/pull/292144/commits/1041a10f2d9d462b9f10f54cab1f1962826d7c8f) should add your personal details to the [nixpkgs maintainer list](
https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) (see [example](https://github.com/NixOS/nixpkgs/pull/288992/commits/ad7ffca7563c23324b7b2652ed7a7340d9f4c368)).
