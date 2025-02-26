From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_oculante:_0.9.1_=E2=86=92_0.9.2?=
Date: Wed, 26 Feb 2025 19:06:59 +0000
Message-ID: <385273.c2685952172@nixpkgs.nixlore.dev>
In-Reply-To: <385273@nixpkgs.nixlore.dev>
References: <385273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385273#issuecomment-2685952172
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause is [non-compliance with the XDG Base Directory specification](https://github.com/woelper/oculante/pull/650) as well as `$HOME` etc. not being a writeable directory (in the build sandbox)
