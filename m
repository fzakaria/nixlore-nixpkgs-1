From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs with appliance by default
Date: Fri, 05 Jan 2024 18:27:44 +0000
Message-ID: <278954.r1806596278@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954#pullrequestreview-1806596278
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`libguestfs-appliance` is not compatible with non-x86 platforms, so this PR breaks `diffoscope` on aarch64-linux.
