From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper fix CUDA devices not being detected.
Date: Wed, 08 Nov 2023 10:00:40 +0000
Message-ID: <266167.c1801484401@nixpkgs.nixlore.dev>
In-Reply-To: <266167@nixpkgs.nixlore.dev>
References: <266167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266167#issuecomment-1801484401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We knew access to `nvidia0` was missing at least [5 days ago](https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1793070423).
