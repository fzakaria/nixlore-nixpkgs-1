From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Wed, 03 Apr 2024 12:28:40 +0000
Message-ID: <297294.rc1549637996@nixpkgs.nixlore.dev>
In-Reply-To: <297294.patch.a4388f4bd3a4@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.patch.a4388f4bd3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1549637996
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,63 +1,64 @@
> -/* List of NixOS maintainers.

Please do not format the `maintainer-list.nix` file, because this might cause merge issue with other pull requests that adds maintainer
