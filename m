From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Fri, 02 May 2025 18:28:00 +0000
Message-ID: <358977.rc2071996472@nixpkgs.nixlore.dev>
In-Reply-To: <358977.rc2071982877@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev> <358977.rc2071982877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r2071996472
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix

Ah, I see. The big diff is not caused by indentation changes but file renaming. I guess there's no reasonable tweak we could do to the commits to teach GitHub to display both files as the diff of the original `default nix`.
