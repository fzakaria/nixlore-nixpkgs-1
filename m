From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Proton Pass Linux client
Date: Thu, 06 Jun 2024 20:44:19 +0000
Message-ID: <317799.c2153377429@nixpkgs.nixlore.dev>
In-Reply-To: <317799@nixpkgs.nixlore.dev>
References: <317799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317799#issuecomment-2153377429
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, building from source doesn't seem like a viable option right now — the Yarn infrastructure in Nixpkgs currently is very shoddy and frankly, nobody knows Yarn well enough to make it work reliably. Upstream uses both a monorepo structure and v2 lockfiles, neither of which are really natively supported in Nixpkgs right now (see #254369). Unpacking the upstream .deb file seems like the only way forward

EDIT: Unpacking the .deb was just... so much easier. Making a PR now
