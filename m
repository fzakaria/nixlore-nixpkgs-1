From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: locales are missing from the source tree
Date: Mon, 17 Mar 2025 13:42:11 +0000
Message-ID: <390590.c2729559037@nixpkgs.nixlore.dev>
In-Reply-To: <390590@nixpkgs.nixlore.dev>
References: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590#issuecomment-2729559037
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this sounds like you are trying to run Forgejo on NixOS without using the `nixos/forgejo` module (`services.forgejo`).
Please use the provided NixOS module instead of running the bare executable from the CLI.

See <https://search.nixos.org/options?query=services.forgejo>.

In case my guess is wrong, please share the bits of your NixOS configuration that use `services.forgejo`. There might be some misconfiguration or footgun we can improve upon and fix.
