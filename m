From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Sun, 24 Nov 2024 21:32:34 +0000
Message-ID: <354451.c2496246007@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2496246007
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t really understand the patch. Why do we need to remove references here?

Also, we should not propagate the `jdk-bootstrap` vs. `jdk-bootstrap'` error here. `disallowedReferences` should just be fixed.
