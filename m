From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guestmount fails due to mismatched appliance
Date: Tue, 11 Feb 2025 17:09:54 +0000
Message-ID: <280881.c2651491541@nixpkgs.nixlore.dev>
In-Reply-To: <280881@nixpkgs.nixlore.dev>
References: <280881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280881#issuecomment-2651491541
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building the appliance in nixpkgs would also help for aarch64 support of libguestfs. It's currently not useable at all on aarch64.

I've made a PR that adds aarch64 support: https://github.com/NixOS/nixpkgs/pull/381224
