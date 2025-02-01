From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.1 -> 257.2
Date: Sat, 01 Feb 2025 14:29:03 +0000
Message-ID: <372292.c2628974586@nixpkgs.nixlore.dev>
In-Reply-To: <372292@nixpkgs.nixlore.dev>
References: <372292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372292#issuecomment-2628974586
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke per-link mDNS for me :(
See https://github.com/systemd/systemd/issues/36126
