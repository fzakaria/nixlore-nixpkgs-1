From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add licenses to moby and c-util
Date: Sat, 26 Oct 2024 10:56:27 +0000
Message-ID: <351233.c2439489590@nixpkgs.nixlore.dev>
In-Reply-To: <351233@nixpkgs.nixlore.dev>
References: <351233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351233#issuecomment-2439489590
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to define the `meta` in a shared location and use it for both to avoid drift and duplication.

Note that you can’t really presently rely on every derivation involved in a build having the correct SBOM info because e.g. our fetchers produce derivations that we don’t separately tag with licenses. That should arguably change, but you should be aware of that pervasive fact.
