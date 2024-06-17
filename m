From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd.sys: make patched source visible, fix build
Date: Mon, 17 Jun 2024 08:42:54 +0000
Message-ID: <318173.c2172705997@nixpkgs.nixlore.dev>
In-Reply-To: <318173@nixpkgs.nixlore.dev>
References: <318173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318173#issuecomment-2172705997
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure seems to be that this secretly depends on https://github.com/NixOS/nixpkgs/pull/320475
