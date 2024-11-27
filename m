From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_digikam:_8.4.0_=E2=86=92_8.5.0?=
Date: Wed, 27 Nov 2024 23:28:28 +0000
Message-ID: <358934.c2504974146@nixpkgs.nixlore.dev>
In-Reply-To: <358934@nixpkgs.nixlore.dev>
References: <358934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358934#issuecomment-2504974146
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samueltardieu Hey can we also include my PR, #356596 in this PR? Currently digikam is broken with `cudaSupport` enabled globally via `nixpkgs.config.cudaSupport`; installing it with cuda support enabled makes its build fail with `Specify CUDA_TOOLKIT_ROOT_DIR` (see PR's related #356525). The changes in the PR addresses the issue

Both our PR can be merged independantly, I have checked that they do not conflict, so the order in which they are accepted has no importance.
