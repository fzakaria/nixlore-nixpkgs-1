From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nodejs`
Date: Wed, 08 Jan 2025 17:31:13 +0000
Message-ID: <372160.c2578234765@nixpkgs.nixlore.dev>
In-Reply-To: <372160@nixpkgs.nixlore.dev>
References: <372160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372160#issuecomment-2578234765
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 22 on unstable builds. Probably specific to Node 20, or something else on stable.

I guess you could use `pkgsi686Linux.nodejs_22` instead if that works on stable too.
