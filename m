From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: mask Linux-only buildInputs on other platforms
Date: Tue, 30 Jan 2024 01:57:14 +0000
Message-ID: <284605.c1915922496@nixpkgs.nixlore.dev>
In-Reply-To: <284605@nixpkgs.nixlore.dev>
References: <284605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284605#issuecomment-1915922496
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`6_0` failing is to be expected. Due to the large compile job that is mongo I had to run `nixpkgs-review` with an explicit 'one at a time' opion: `nix run 'nixpkgs#nixpkgs-review' -- pr --build-args "--max-jobs 1" 284605 --post-result` -- in case anyone else is hitting some wonderful system load of 50.
