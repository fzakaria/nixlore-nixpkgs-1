From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Mon, 11 Nov 2024 20:25:59 +0000
Message-ID: <355153.c2468965854@nixpkgs.nixlore.dev>
In-Reply-To: <355153@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#issuecomment-2468965854
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to draft this PR and refactor this builder into a setup hook with phases, *a la* `rustPlatform.buildRustPackage`.
