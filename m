From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvmfr: backport security patch for potential buffer overflow & build fix for linux_6_10
Date: Thu, 29 Aug 2024 06:08:30 +0000
Message-ID: <331206.c2316786207@nixpkgs.nixlore.dev>
In-Reply-To: <331206@nixpkgs.nixlore.dev>
References: <331206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331206#issuecomment-2316786207
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another patch that fixes a potential buffer overflow vulnerability reported in https://github.com/gnif/LookingGlass/issues/1133
