From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: revert defaults to openpgp in 2.4 branch
Date: Mon, 01 Jan 2024 11:52:37 +0000
Message-ID: <262928.r1799786483@nixpkgs.nixlore.dev>
In-Reply-To: <262928@nixpkgs.nixlore.dev>
References: <262928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262928#pullrequestreview-1799786483
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

- [x] Compared `24-revert-rfc4880bis-defaults.patch` with other distros patches, looks good to me
  - Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gnupg/-/raw/main/gnupg-2.4-revert_default_rfc4880bis.patch?ref_type=heads
  - Fedora: https://src.fedoraproject.org/fork/jjelen/rpms/gnupg2/raw/5a2631500d5f46b8b435111a0df36abd8191d82b/f/gnupg2-revert-rfc4880bis.patch
- [x] Built `gnupg` for x86_64 linux, tested basic keygen

Thx @dvzrv for poking this, btw :+1:

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
