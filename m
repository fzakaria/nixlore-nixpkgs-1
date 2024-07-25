From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: update hash
Date: Thu, 25 Jul 2024 16:23:28 +0000
Message-ID: <329937.c2250882103@nixpkgs.nixlore.dev>
In-Reply-To: <329937@nixpkgs.nixlore.dev>
References: <329937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329937#issuecomment-2250882103
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BobHanson I'm assuming the Jmol-16.2.19 tarball update was intentional, but just pinging you due to the very remote possibility that this is a malicious change by a third-party. The `.zip` and the `.tar.gz` files changed since the original 16.2.19 release on July 23rd. The original sha256sum for the .zip was `a32ea525de0afb983fd5e6f7841dc42f1e77cb11ab0162205cea02a52a4312f5` and it is now `e6930e9b9a90b9b686b4a7a2221a862180c5e71ec8e2de2fee6ce7eaf9107eb7`.
