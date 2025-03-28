From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vllm_v0.6.2_=E2=86=92_v0.6.6.post1?=
Date: Fri, 28 Mar 2025 00:10:43 +0000
Message-ID: <377120.c2759862766@nixpkgs.nixlore.dev>
In-Reply-To: <377120@nixpkgs.nixlore.dev>
References: <377120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377120#issuecomment-2759862766
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the issues is that at some point the upstream developers changed the way that they detected ROCm. The branch I created needs work to accomodate this. I simply went back to 0.6.X so I could work on all the other issues affecting ROCm.
