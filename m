From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: 23.08.0 -> 23.11.0
Date: Sat, 04 Nov 2023 14:02:17 +0000
Message-ID: <264817.c1793452141@nixpkgs.nixlore.dev>
In-Reply-To: <264817@nixpkgs.nixlore.dev>
References: <264817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264817#issuecomment-1793452141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning is caused by a difference in how [we interpret pkg-config files](https://bugs.php.net/patch-display.php?bug_id=76826&patch=bug76826.poc.0.patch&revision=1538723399&download=1) compared to CMake. It can be safely ignored.
