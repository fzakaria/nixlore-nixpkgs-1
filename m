From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Wed, 25 Jun 2025 23:11:03 +0000
Message-ID: <420063.c3006493128@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063#issuecomment-3006493128
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks in `xgcc` because it’s too good. I think we should remove `xgcc` to unblock this.
