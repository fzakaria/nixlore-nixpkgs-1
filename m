From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: fix `checkPhase` on sandboxed Darwin
Date: Wed, 21 May 2025 06:26:16 +0000
Message-ID: <398188.c2896748565@nixpkgs.nixlore.dev>
In-Reply-To: <398188@nixpkgs.nixlore.dev>
References: <398188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398188#issuecomment-2896748565
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be the same as #382403. The issue occurs outside the sandbox as well.
