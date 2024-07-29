From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker: move default from 24.x to 27.x, docker_24 mark as vulnerable, docker_{25,26}: bump
Date: Mon, 29 Jul 2024 21:52:17 +0000
Message-ID: <330109.c2257073353@nixpkgs.nixlore.dev>
In-Reply-To: <330109@nixpkgs.nixlore.dev>
References: <330109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330109#issuecomment-2257073353
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must be backported somehow and that's a bit tricky since 24.05 released with 24 as the default.

We must either:

1. Patch v24 to fix the CVE
2. Mark Docker as vulnerable on 24.05
3. Bump Docker to a version >v24 on 24.05

cc @wegank @Mic92
