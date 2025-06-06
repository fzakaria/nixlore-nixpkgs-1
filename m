From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pre-commit:_4.0.1_=E2=86=92_4.2.0?=
Date: Fri, 06 Jun 2025 14:31:27 +0000
Message-ID: <411111.c2949450303@nixpkgs.nixlore.dev>
In-Reply-To: <411111@nixpkgs.nixlore.dev>
References: <411111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411111#issuecomment-2949450303
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The addition of `julia` breaks `pre-commit` on macOS/Darwin, because `julia` does not work on macOS (only `julia-bin` does).
