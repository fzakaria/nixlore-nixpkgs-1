From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Thu, 22 Aug 2024 14:31:47 +0000
Message-ID: <312884.r2254694399@nixpkgs.nixlore.dev>
In-Reply-To: <312884@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#pullrequestreview-2254694399
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you format it with `nixfmt-rfc-style` and look into the build error?

```
error: failed to load manifest for dependency `connectorx`
Caused by:
  failed to parse manifest at `/build/source/connectorx/Cargo.toml`
Caused by:
  dependency (serde) specified without providing a local path, Git repository, version, or workspace dependency to use
```
