From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdrkit: fix build with clang 16
Date: Fri, 10 Nov 2023 14:57:52 +0000
Message-ID: <266627.c1805891072@nixpkgs.nixlore.dev>
In-Reply-To: <266627@nixpkgs.nixlore.dev>
References: <266627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266627#issuecomment-1805891072
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266627` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- cloud-init
- cloud-init.dist
- devede
- devede.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- zpool-auto-expand-partitions

  7 packages built:

- cdrkit
- cloud-utils
- cloud-utils.guest
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- html2text
