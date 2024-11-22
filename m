From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Fri, 22 Nov 2024 21:48:58 +0000
Message-ID: <357444.c2494922122@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#issuecomment-2494922122
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, someone with the commit bit will pass by eventually. You could look for someone who often merges go modules and request a review

By the way, it probably makes sense to
- remove the various TODOs and comments in the derivation
- specify platforms in the meta? (I don't know if this is common for go derivations)
