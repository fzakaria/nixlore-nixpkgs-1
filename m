From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Keyd application mapping
Date: Sun, 07 Jan 2024 15:16:17 +0000
Message-ID: <279348.c1880087146@nixpkgs.nixlore.dev>
In-Reply-To: <279348@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348#issuecomment-1880087146
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good job. I'll be able to test it later (maybe next weekend), it looks good from a quick review.
But you removed all systemd hardening, which is not good. I guess you can only remove `RestrictSUIDSGID`. See https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RestrictSUIDSGID=
