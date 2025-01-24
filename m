From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vst2-sdk: init at 2018-06-11
Date: Fri, 24 Jan 2025 16:31:00 +0000
Message-ID: <376433.rc1928950318@nixpkgs.nixlore.dev>
In-Reply-To: <376433.patch.80b19f8e497a@nixpkgs.nixlore.dev>
References: <376433@nixpkgs.nixlore.dev> <376433.patch.80b19f8e497a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376433#discussion_r1928950318
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
> @@ -23,6 +23,7 @@
>    libXScrnSaver,
>    libGL,
>    libxcb,
> +  vst-sdk,

Correct me if I am mistaken, but doesn't adding this to the input make this package `unfree` regardless of the value of `enableVST2`?
