From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker images built through `pkgsCross`+`pkgsMusl` contain build host artifacts
Date: Sat, 01 Jun 2024 10:17:37 +0000
Message-ID: <316114.c2143394152@nixpkgs.nixlore.dev>
In-Reply-To: <316114@nixpkgs.nixlore.dev>
References: <316114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316114#issuecomment-2143394152
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that does indeed remove the x86 binaries and linux headers from the docker images I tried building (for armv7l, aarch64, and riscv64).
