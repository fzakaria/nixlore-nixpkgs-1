From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-source-releases: always use python3Minimal
Date: Wed, 01 May 2024 21:15:48 +0000
Message-ID: <306697.c2089151996@nixpkgs.nixlore.dev>
In-Reply-To: <306697@nixpkgs.nixlore.dev>
References: <306697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306697#issuecomment-2089151996
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The force push uses `buildPackages.python3Minimal`, which is needed for Darwin cross-compilation.
