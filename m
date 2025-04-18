From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.6 -> 2.13.8
Date: Fri, 18 Apr 2025 06:44:52 +0000
Message-ID: <399595.c2814685251@nixpkgs.nixlore.dev>
In-Reply-To: <399595@nixpkgs.nixlore.dev>
References: <399595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399595#issuecomment-2814685251
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/396195 updated to 2.14.2, that too has the vulnerabilities fixed. Either one is fine. The 2.14.x versions will have longer support, so it makes sense to switch to those for 25.05. If that ends up our approach, then i am happy to close this PR. I'll leave this open until 2.14.x is properly tested and the decision is made.
