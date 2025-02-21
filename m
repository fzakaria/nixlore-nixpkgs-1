From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_PyTorch_dependency_rocmPackages=5F5_?= =?utf-8?q?=E2=86=92_rocmPackages=5F6?=
Date: Fri, 21 Feb 2025 05:10:36 +0000
Message-ID: <383836.c2673466119@nixpkgs.nixlore.dev>
In-Reply-To: <383836@nixpkgs.nixlore.dev>
References: <383836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383836#issuecomment-2673466119
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, actually, this turns out to be more complex than I thought, thanks to rocm >=6.3 having a hard dependency on hipblaslt, which doesn't work for the GFX10 archituectures, only GFX9 and GFX11. Hmm.
