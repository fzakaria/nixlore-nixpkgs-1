From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Thu, 28 Aug 2025 09:00:43 +0000
Message-ID: <408433.c3232601737@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-3232601737
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you don't care if zfs tools are built with the same compiler as the kernel `HOSTCC`, sure. i don't see why not, since you are already setting `KERNEL_*`.
