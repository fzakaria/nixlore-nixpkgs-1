From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add stripJavaArchivesHook and use treewide
Date: Sun, 17 Mar 2024 01:27:28 +0000
Message-ID: <296549.c2002240541@nixpkgs.nixlore.dev>
In-Reply-To: <296549@nixpkgs.nixlore.dev>
References: <296549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296549#issuecomment-2002240541
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add the hook to cie-middleware-linux and bisq-desktop? Both are using strip-nondeterminism.

AFACT cie-middleware-linux doesn't build on master ATM, but I'll try the other one
