From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Fri, 01 Mar 2024 19:50:07 +0000
Message-ID: <284874.c1973817524@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1973817524
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a lot of things. Most notably it makes secure boot with aarch64 impossible because of weird defaults, an assertion and a qemu machine type that is x86 only. I'm biased to revert it.
