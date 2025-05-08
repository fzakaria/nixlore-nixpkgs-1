From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kexec-tools: 2.0.29 -> 2.0.31
Date: Thu, 08 May 2025 14:36:32 +0000
Message-ID: <398743.c2863294752@nixpkgs.nixlore.dev>
In-Reply-To: <398743@nixpkgs.nixlore.dev>
References: <398743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398743#issuecomment-2863294752
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also add zstd to build inputs (see https://github.com/horms/kexec-tools/commit/60ce9bdf0e5cf37ee3db3586ffc8b17f8cbb5aa3)? This fixes the loading of vmlinuz.efi on a machine I have access to.
