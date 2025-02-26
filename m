From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:20:01 +0000
Message-ID: <385366.c2686222768@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686222768
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you're right, this environment variable is somehow set to that path when I run `env`! I have no idea where it comes from. Not behind a proxy either.

Where would I start looking to find what sets it?
