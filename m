From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove usage of emulator for shell completions
Date: Thu, 17 Jul 2025 08:59:13 +0000
Message-ID: <422712.c3083240795@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712#issuecomment-3083240795
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally you get what you get with overrideAttrs — virtually any override is dependent on implementation details of the package that are liable to change.  Nixpkgs changes are liable to require adjustment of overrides at any time.  In this case, you can get what you want by using an overlay, or by additionally overriding the buildPackages passed to the package.
