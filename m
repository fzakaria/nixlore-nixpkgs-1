From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch with XSA-464
Date: Tue, 12 Nov 2024 20:17:51 +0000
Message-ID: <355434.c2471497238@nixpkgs.nixlore.dev>
In-Reply-To: <355434@nixpkgs.nixlore.dev>
References: <355434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355434#issuecomment-2471497238
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Can we make the XSA fetching stuff more normal? It’s one thing to get bikeshedded into all those bells and whistles when they don’t harm anyone, but in this case the mismatch between the expectations of the fancy stuff and the reality of how the patches were released has actively impeded deploying a security patch. (Though apparently the series might not apply cleanly anyway…)
