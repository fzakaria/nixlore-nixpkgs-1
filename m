From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Thu, 17 Jul 2025 08:11:56 +0000
Message-ID: <425246.c3083078170@nixpkgs.nixlore.dev>
In-Reply-To: <425246@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#issuecomment-3083078170
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH. SHIT. I just realized this is darwin stdenv, we might not be able to use fetchpatch at all... @alyssais i'd appreciate it if you checked darwin too, not super familiar with this.
