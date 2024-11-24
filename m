From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] distant: init at 0.20.0
Date: Sun, 24 Nov 2024 05:16:57 +0000
Message-ID: <358612.rc1855366276@nixpkgs.nixlore.dev>
In-Reply-To: <358612.patch.76a8ccc255e4@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev> <358612.patch.76a8ccc255e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612#discussion_r1855366276
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3894,6 +3894,12 @@
>      githubId = 631802;
>      keys = [ { fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9"; } ];
>    };
> +  chipsenkbeil = {
> +    email = "nyxar49@gmail.com";

Why are these all your email?

Also: these seem to be the maintainers of the upstream project. You should only add yourself as a maintainer in this case.
