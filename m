From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Fri, 19 Jan 2024 16:53:56 +0000
Message-ID: <281918.c1900760092@nixpkgs.nixlore.dev>
In-Reply-To: <281918@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#issuecomment-1900760092
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also remove the vendored patch file, add `fetchpatch` to the arguments at the top of the file, and squash everything into one commit. maybe `foxotron: fetch assimp patches to fix build`.
