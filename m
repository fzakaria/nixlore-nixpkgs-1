From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create outputsToInstall outputs in main derivation
Date: Thu, 04 Jan 2024 19:01:12 +0000
Message-ID: <270232.c1877611275@nixpkgs.nixlore.dev>
In-Reply-To: <270232@nixpkgs.nixlore.dev>
References: <270232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270232#issuecomment-1877611275
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I overengineered `texlive.withPackages`.

To prove my point, I forgot to actually set `meta.outputsToInstall` to the desired value in this PR... now fixed.
