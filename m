From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_zbar_0.23.92_=E2=86=92_0.23.93?=
Date: Thu, 07 Nov 2024 15:25:24 +0000
Message-ID: <338863.c2462520548@nixpkgs.nixlore.dev>
In-Reply-To: <338863@nixpkgs.nixlore.dev>
References: <338863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338863#issuecomment-2462520548
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trail of Bits published another unpatched vulnerability:
https://blog.trailofbits.com/2024/10/31/fuzzing-between-the-lines-in-popular-barcode-software/
The provided patch should be backported:
https://github.com/trail-of-forks/zbar/commit/6059b7f2c97595aca5077e6c357617ff132e79fd.patch
