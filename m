From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.5.2 -> 5.6.0
Date: Thu, 18 Jan 2024 12:46:18 +0000
Message-ID: <272073.rc1457391821@nixpkgs.nixlore.dev>
In-Reply-To: <272073.rc1439453972@nixpkgs.nixlore.dev>
References: <272073@nixpkgs.nixlore.dev> <272073.rc1439453972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272073#discussion_r1457391821
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/version.json b/pkgs/development/libraries/ndi/version.json
> @@ -1 +1 @@
> -{"hash": "sha256:70e04c2e7a629a9854de2727e0f978175b7a4ec6cf4cd9799a22390862f6fa27", "version": "5.5.2"}
> +{"hash": "sha256:4ff4b92f2c5f42d234aa7d142e2de7e9b045c72b46ad5149a459d48efd9218de", "version": "5.6.0"}

I don't think that matching & replacing nix code in an update script is nicer than rendering and parsing JSON. This is fine.
