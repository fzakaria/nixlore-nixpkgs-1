From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxml2:_2.12.4_=E2=86=92_2.12.5?=
Date: Sun, 04 Feb 2024 19:07:53 +0000
Message-ID: <286300.c1925884229@nixpkgs.nixlore.dev>
In-Reply-To: <286300@nixpkgs.nixlore.dev>
References: <286300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286300#issuecomment-1925884229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it should go to staging or staging-next. It affect XMLReader but apparently only when DTD validation and XInclude expansion is enabled. Not sure if some projects do that on untrusted output.
