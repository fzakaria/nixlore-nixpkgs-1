From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-source-releases: always use python3Minimal
Date: Thu, 02 May 2024 10:48:51 +0000
Message-ID: <306697.c2090182520@nixpkgs.nixlore.dev>
In-Reply-To: <306697@nixpkgs.nixlore.dev>
References: <306697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306697#issuecomment-2090182520
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually fine with overriding it for all the source releases rather than the ones that strictly need it but it would be slightly nicer not to end up with pretty much always needing two copies of Python in the store.

Would it be hard to switch to non-minimal Python after bootstrapping?
