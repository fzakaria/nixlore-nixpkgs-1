From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk-inventory-x: add support for aarch64-darwin
Date: Tue, 12 Dec 2023 22:58:46 +0000
Message-ID: <271672.c1852944584@nixpkgs.nixlore.dev>
In-Reply-To: <271672@nixpkgs.nixlore.dev>
References: <271672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271672#issuecomment-1852944584
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to mark Disk Inventory X as `x86_64-darwin` only as its release is not a universal binary and hasn't been updated to natively support Apple Silicon. As an alternative it can still be installed as `pkgsx86_64Darwin.disk-inventory-x`. Apologies this is a confusing system 😓
