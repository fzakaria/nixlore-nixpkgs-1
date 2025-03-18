From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manim: fix build
Date: Tue, 18 Mar 2025 23:48:03 +0000
Message-ID: <391025.c2734968877@nixpkgs.nixlore.dev>
In-Reply-To: <391025@nixpkgs.nixlore.dev>
References: <391025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391025#issuecomment-2734968877
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bpeetz

Hey i can also apply the same fix to the manim-slides package.  Do you want me to add it to the PR?
I also realized simply removing the `av` dependency from the `manim-slides` derivation fixes the issue. (it gets the correct version of `av` from the manim package)
