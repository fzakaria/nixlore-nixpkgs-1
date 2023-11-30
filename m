From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.openai-triton_2.0.0_?= =?utf-8?q?=E2=86=92_2.1.1?=
Date: Thu, 30 Nov 2023 22:10:40 +0000
Message-ID: <271212.c1834642172@nixpkgs.nixlore.dev>
In-Reply-To: <271212@nixpkgs.nixlore.dev>
References: <271212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271212#issuecomment-1834642172
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to try https://github.com/openai/triton/tree/release/2.1.x and see if it works for both before resorting to separate commits.
Edit: This won't work as it does not have the ROCm PR's changes.
We may want to change ``openai-triton`` to an unstable variant for the time being.
