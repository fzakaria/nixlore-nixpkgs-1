From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Wed, 17 Jan 2024 04:31:55 +0000
Message-ID: <273641.rc1454559582@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1454212471@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1454212471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1454559582
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "${version}-${release}";
> +
> +  src = fetchbzr {
> +    url = "https://code.launchpad.net/~arcachofo/simulide/${branch}";
> +    inherit rev sha256;
> +  };
> +
> +  postPatch = ''

Okay, change done! But just one question. How did you know it wasn't being effective?
