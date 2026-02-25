From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim lockfile generation fails: `SIGBUS: Illegal storage access`
Date: Wed, 25 Feb 2026 04:52:41 +0000
Message-ID: <308593.c3956786085@nixpkgs.nixlore.dev>
In-Reply-To: <308593@nixpkgs.nixlore.dev>
References: <308593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-3956786085
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin locks down file access, so this is probably not fixable.
