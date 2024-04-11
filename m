From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "Unwrap python scripts when building an environment"
Date: Thu, 11 Apr 2024 13:20:54 +0000
Message-ID: <302385.c2049681999@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385#issuecomment-2049681999
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please explore properly fixing this in another PR. Getting this fixed is release critical, the new feature is not, and fixing this will cause a lot of rebuilds, hence we should get this definitely into the next staging-next cycle to not delay build failure fixing for the 24.05 release.

Understandable. It's a bit unfortunate since I was hoping to get the fixed venv behaviour in 24.05, but oh well.

Are there any known/suspected affected packages apart from xonsh and pretalx? It's a bit hard to verify that the proposed fix works with just two examples and (seemingly?) no relevant tests.
