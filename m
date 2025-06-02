From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp-cli: 0.0.1748404992-ga3f78f -> 0.0.1748865683-g71e54e
Date: Mon, 02 Jun 2025 10:18:37 +0000
Message-ID: <411982.c2929865510@nixpkgs.nixlore.dev>
In-Reply-To: <411982@nixpkgs.nixlore.dev>
References: <411982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411982#issuecomment-2929865510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Please squash the finalAttrs commit into the first commit adding the version test. Or alternatively, do the finalAttrs move as a separate step upfront.

Can't merge as is, with the third commit, but also can't squash merge, because the version update should surely stay separate.
