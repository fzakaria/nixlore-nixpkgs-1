From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: reuse http session across requests
Date: Tue, 28 Jan 2025 22:42:23 +0000
Message-ID: <377632.c2620204363@nixpkgs.nixlore.dev>
In-Reply-To: <377632@nixpkgs.nixlore.dev>
References: <377632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377632#issuecomment-2620204363
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unfortunate that changing the FOD implementation also rebuilds the packages, since the non-FOD part also lives in the same file.
Maybe it should be separated out in some way to avoid this.
