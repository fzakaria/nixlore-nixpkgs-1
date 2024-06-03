From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbugs: switch to new upstream
Date: Mon, 03 Jun 2024 09:10:14 +0000
Message-ID: <316714.c2144684791@nixpkgs.nixlore.dev>
In-Reply-To: <316714@nixpkgs.nixlore.dev>
References: <316714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316714#issuecomment-2144684791
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change since the last review: changed `platform.linux` to `platforms = [ "i686-linux" "x86_64-linux"];` because `platform.linux` also includes "aarch64-linux" and this package cannot be installed on arm.
