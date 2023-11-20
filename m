From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstpd: 0.0.8 -> 0.1.0
Date: Mon, 20 Nov 2023 22:20:59 +0000
Message-ID: <268655.rc1399820747@nixpkgs.nixlore.dev>
In-Reply-To: <268655.patch.bf004a47b88d@nixpkgs.nixlore.dev>
References: <268655@nixpkgs.nixlore.dev> <268655.patch.bf004a47b88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268655#discussion_r1399820747
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9220,6 +9220,15 @@
>      githubId = 1621930;
>      name = "Kamil Chmielewski";
>    };
> +  kamillaova = {

This should be added in a separate commit and be added in this order:
    maintainers: add kamillaova
    mstpd: 0.0.8 -> 0.1.0
