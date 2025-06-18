From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Blank plater view with OpenGL error 1286
Date: Wed, 18 Jun 2025 05:36:13 +0000
Message-ID: <415703.c2982750646@nixpkgs.nixlore.dev>
In-Reply-To: <415703@nixpkgs.nixlore.dev>
References: <415703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415703#issuecomment-2982750646
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Means that is an option to unbreak it.
@FliegendeWurst opinions about using that patch vs pinning wxGTK for prusa-slicer again?
(of course the patch would need to be vendored to nixpkgs, not fetched - this is just a random fork of the arch package maintainer)
