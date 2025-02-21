From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_PyTorch_dependency_rocmPackages=5F5_?= =?utf-8?q?=E2=86=92_rocmPackages=5F6?=
Date: Fri, 21 Feb 2025 06:12:26 +0000
Message-ID: <383836.c2673565142@nixpkgs.nixlore.dev>
In-Reply-To: <383836@nixpkgs.nixlore.dev>
References: <383836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383836#issuecomment-2673565142
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that's actually fine, because pytorch will detect if it's on GFX10, and fall back to using hipblas instead.
