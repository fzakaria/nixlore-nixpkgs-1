From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kexec-tools: 2.0.29 -> 2.0.31
Date: Fri, 09 May 2025 07:51:31 +0000
Message-ID: <398743.c2865522323@nixpkgs.nixlore.dev>
In-Reply-To: <398743@nixpkgs.nixlore.dev>
References: <398743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398743#issuecomment-2865522323
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also add zstd to build inputs (see [horms/kexec-tools@60ce9bd](https://github.com/horms/kexec-tools/commit/60ce9bdf0e5cf37ee3db3586ffc8b17f8cbb5aa3))? This fixes the loading of vmlinuz.efi on a machine I have access to.

@wegank It still builds, but the tests don't seem to work anymore.
