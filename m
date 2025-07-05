From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sat, 05 Jul 2025 18:52:50 +0000
Message-ID: <369997.c3039695694@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3039695694
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having multiple python executables with different names is standard python practice. It may not be entirely idiomatic for nix but it would be nice if it "just worked" nonetheless, especially since the versions are expected not to clash due to different names anyway.
