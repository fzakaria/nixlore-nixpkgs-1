From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: fix cross builds
Date: Fri, 17 Jan 2025 09:50:55 +0000
Message-ID: <371477.c2597844757@nixpkgs.nixlore.dev>
In-Reply-To: <371477@nixpkgs.nixlore.dev>
References: <371477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371477#issuecomment-2597844757
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPackages` is the same as `pkgs` except it has `hostPlatform = buildPlatform`.
It only becomes relevant when you need native tools when cross compiling.
