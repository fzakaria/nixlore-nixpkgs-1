From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 16:35:11 +0000
Message-ID: <424464.c4500520236@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4500520236
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rwxae oh! When I started this PR in July 2025 it defaulted to false! Didn't think to look to see if that had changed.

I didn't quite understand your and @MattSturgeon's comment, some of my interpretations:

- Because this is merged into unstable it's ok that it's a breaking change to people who previously managed their plugins
- Because plugins are a breaking change to people who manually managed we shouldn't enable/configure the plugin system unless it's system state > 25.11
- To enable plugins by default we should only set that to true if system state > 25.11
- [Maybe another option?]
