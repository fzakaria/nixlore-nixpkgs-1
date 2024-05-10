From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nanomq:_0.20.8_=E2=86=92_0.21.8?=
Date: Fri, 10 May 2024 22:08:40 +0000
Message-ID: <284345.c2105327849@nixpkgs.nixlore.dev>
In-Reply-To: <284345@nixpkgs.nixlore.dev>
References: <284345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284345#issuecomment-2105327849
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.21.8 addresses CVE-2024-25767

A "pre-release" 0.21.9 also addresses CVE-2024-31040 & CVE-2024-31041, but it's unclear how they treat "pre-releases". Might be better to add a patch for those?
