From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 14:16:14 +0000
Message-ID: <351429.c2439598432@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439598432
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the conventional metonym of Hydra to refer to the entire builder farm – which invariably has a high level of trust placed in it even if it’s not quite as high as the central coordinator node. It’s about systematic security posture rather than responding reactively to threats once it’s already too late. Admittedly, we should in any case work on significantly tightening the sandboxing of our trusted builds.

I also just don’t think it’s a good use of resources for us to spend CPU cycles, storage, and bandwidth on building old browser engines, end‐of‐life Node.js versions, insecure JDKs, and so on, just to make it easier for people to expose themselves to RCE vulnerabilities; the packages that are the biggest attack surfaces are also often the packages that take the longest to build and produce the largest cached outputs.
