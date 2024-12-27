From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 24.08 -> 24.12
Date: Fri, 27 Dec 2024 14:16:52 +0000
Message-ID: <368063.c2563744245@nixpkgs.nixlore.dev>
In-Reply-To: <368063@nixpkgs.nixlore.dev>
References: <368063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368063#issuecomment-2563744245
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmbaur While on it, could you add another patch for moving it into the by-name structure?

What do we think that would look like? Since `coreboot-toolchain` is an attrset of derivations, I don't think it's immediately transferable to `pkgs/by-name` without some restructuring.
