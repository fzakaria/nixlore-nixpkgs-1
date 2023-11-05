From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 15:55:28 +0000
Message-ID: <265668.c1793775109@nixpkgs.nixlore.dev>
In-Reply-To: <265668@nixpkgs.nixlore.dev>
References: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668#issuecomment-1793775109
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-initrd test works for that if you disable the systemd-initrd part (see patch above). I don't think there's a good way to make it generic though without https://github.com/NixOS/nixpkgs/pull/176557/. Should I just copy paste?
