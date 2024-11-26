From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Tue, 26 Nov 2024 22:39:49 +0000
Message-ID: <355153.c2502083360@nixpkgs.nixlore.dev>
In-Reply-To: <355153@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#issuecomment-2502083360
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, what was the reason behind not using `-Dproject.build.outputTimestamp=`? Maybe that doesn't work with multiple `pom.xml` files?
