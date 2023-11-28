From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:57:12 +0000
Message-ID: <270475.rc1408090090@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.345f8000dc49@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.345f8000dc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408090090
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11943,6 +11943,12 @@
>      githubId = 9799623;
>      name = "Rick van Schijndel";
>    };
> +  minersebas = {

I think you should reword the commit to use the attribute name: `maintainers: add minersebas`.
