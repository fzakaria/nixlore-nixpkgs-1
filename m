From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/python3Packages: pytest segfaults across multiple packages on Apple silicon
Date: Sat, 12 Jul 2025 20:56:30 +0000
Message-ID: <423831.c3066040844@nixpkgs.nixlore.dev>
In-Reply-To: <423831@nixpkgs.nixlore.dev>
References: <423831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423831#issuecomment-3066040844
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After consulting with @reckenrode, he pointed out https://github.com/pytorch/pytorch/issues/149201

There's an underlying crash in OpenMP.

$BADWORD
