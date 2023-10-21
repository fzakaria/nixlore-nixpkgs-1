From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sat, 21 Oct 2023 17:23:57 +0000
Message-ID: <262579.c1773869439@nixpkgs.nixlore.dev>
In-Reply-To: <262579@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#issuecomment-1773869439
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the patch what makes qemu_test small? If not, I wonder if it would make sense to add a qemu_super_minimal or something that has the same small closure size without NixOS specific patch(es), and build qemu_test on top of that...?
