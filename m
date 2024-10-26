From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 14:08:13 +0000
Message-ID: <351429.c2439595492@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439595492
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that came to my mind at the same time: hydra at the moment doesn't even build the packages - it only does the eval, signing, compression, etc. So that already improves (solves?) the situation against supply chain attacks on hydra.
