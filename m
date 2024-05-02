From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs 0.85: process_memory_range.cc(75) read out of range
Date: Thu, 02 May 2024 17:18:38 +0000
Message-ID: <308565.c2091105461@nixpkgs.nixlore.dev>
In-Reply-To: <308565@nixpkgs.nixlore.dev>
References: <308565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308565#issuecomment-2091105461
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's still present.

I added a test: `nix run github:emmanuelrosa/nixpkgs-nwjs-0.85-issue#hello-nwjs-0_87`
