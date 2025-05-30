From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libportal-qt6-0.9.1
Date: Fri, 30 May 2025 20:22:05 +0000
Message-ID: <399951.c2923405147@nixpkgs.nixlore.dev>
In-Reply-To: <399951@nixpkgs.nixlore.dev>
References: <399951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399951#issuecomment-2923405147
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this patch is needed: https://github.com/flatpak/libportal/commit/796053d2eebe4532aad6bd3fd80cdf3b197806ec.patch

Similar issue from arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libportal/-/issues/1
