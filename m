From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_frida-python_16.0.19_=E2=86=92_16.2.5?=
Date: Sun, 29 Sep 2024 06:04:29 +0000
Message-ID: <316092.c2381121757@nixpkgs.nixlore.dev>
In-Reply-To: <316092@nixpkgs.nixlore.dev>
References: <316092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316092#issuecomment-2381121757
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approved by accident. This is broken due to the new build system @oleavr implemented, which doesn't work on nixos (due to sandboxing). I am working with him on fixes upstream.
