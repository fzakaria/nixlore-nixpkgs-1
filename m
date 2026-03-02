From: "neutralinsomniac" <neutralinsomniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crashdump: kexec unrecognized option on raspberry pi
Date: Mon, 02 Mar 2026 14:26:29 +0000
Message-ID: <376525.c3984730634@nixpkgs.nixlore.dev>
In-Reply-To: <376525@nixpkgs.nixlore.dev>
References: <376525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376525#issuecomment-3984730634
X-GitHub-Login: neutralinsomniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have fixed it on our board!
`[    0.000000] crashkernel reserved: 0x0000000047200000 - 0x0000000067200000 (512 MB)`
