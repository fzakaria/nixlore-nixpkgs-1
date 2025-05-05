From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Mon, 05 May 2025 10:39:10 +0000
Message-ID: <404324.rc2073215107@nixpkgs.nixlore.dev>
In-Reply-To: <404324.r2814415180@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev> <404324.r2814415180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#discussion_r2073215107
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/deps.json b/pkgs/by-name/pk/pkl/deps.json

Why did you regenerate `deps.json`? When I worked on a native build for `pkl` I didn't have the need to do that.
