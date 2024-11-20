From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 20:03:02 +0000
Message-ID: <357395.c2489442382@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2489442382
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that is true if you accept `replaceVars` and `replaceVarsWith { }` being different. This would result in people nitpicking `replaceVars` into being essentially deprecated, or introducing `replaceVars2 = replaceVarsWith { }`, though. Anyway, I don’t know if `null` will be a meaningful problem here in practice, so I’m happy to proceed with this version.
