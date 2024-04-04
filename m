From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2021.8.0 -> 2021.11.0
Date: Thu, 04 Apr 2024 07:42:37 +0000
Message-ID: <301391.r1978989803@nixpkgs.nixlore.dev>
In-Reply-To: <301391@nixpkgs.nixlore.dev>
References: <301391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301391#pullrequestreview-1978989803
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be careful not to bump `tbb_2021_8` from 2021.8.0 to 2021.11.0: https://github.com/NixOS/nixpkgs/blob/ae8f15ae441a54f9579c94186ab6d715fb9266c9/pkgs/top-level/all-packages.nix#L17093

Instead, try something like `tbb_2021_11: init at 2021.11.0`.
