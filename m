From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sat, 21 Oct 2023 17:58:04 +0000
Message-ID: <262579.c1773878692@nixpkgs.nixlore.dev>
In-Reply-To: <262579@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#issuecomment-1773878692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we end up with yet another QEMU build.  I'm not sure that's an improvement.  (There's also the secret QEMU build defined in lib (eww) used for emulation.)
