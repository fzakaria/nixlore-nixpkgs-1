From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.consul: 1.1.0 -> 1.6.0, use fork from criteo
Date: Wed, 10 Dec 2025 11:50:16 +0000
Message-ID: <425021.r3562168686@nixpkgs.nixlore.dev>
In-Reply-To: <425021@nixpkgs.nixlore.dev>
References: <425021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425021#pullrequestreview-3562168686
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Please let me know if it is preferred to just deprecate consul and make a new py-consul pkg (the upstream name) instead of switching the existing (but dead) pkg. The python package would still be imported as consul.

I think this is the preferred method if the name and branding is very similar, judging from previous switch-to-fork merges. It is still referenced by `python3Packages.consul`, so no need to add rename aliases.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
