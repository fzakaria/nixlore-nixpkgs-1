From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Wed, 26 Mar 2025 07:22:52 +0000
Message-ID: <379534.c2753451282@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2753451282
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can pick a "safer" set of system images for the android-studio-full package (i.e. the default configuration of androidenv.androidSdk gives all but the ones that prove to be routinely problematic). I have seen this happen rarely on a couple packages.
