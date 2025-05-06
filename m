From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Tue, 06 May 2025 18:44:55 +0000
Message-ID: <403805.c2855575596@nixpkgs.nixlore.dev>
In-Reply-To: <403805@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#issuecomment-2855575596
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling back to -beta4 to re-enable zeroad. 

There's a PR to work with -beta6, but it depends on a substantial group of commits before it. Better to let them catch up. https://gitea.wildfiregames.com/0ad/0ad/issues/7789
