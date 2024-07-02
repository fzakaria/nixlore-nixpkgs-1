From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Tue, 02 Jul 2024 09:55:37 +0000
Message-ID: <323133.r2153328541@nixpkgs.nixlore.dev>
In-Reply-To: <323133@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#pullrequestreview-2153328541
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested in a local package on NixOS 24.05 and ran an Ubuntu 24.04 guest VM via a Quickemu with SPICE. I was able to connect to smb://10.0.2.4/qemu

Reviewed-by: flexiondotorg <flexiondotorg@users.noreply.github.com>
