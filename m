From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yewtube: post() got an unexpected keyword argument 'proxies'
Date: Mon, 31 Mar 2025 17:32:43 +0000
Message-ID: <394572.c2766911405@nixpkgs.nixlore.dev>
In-Reply-To: <394572@nixpkgs.nixlore.dev>
References: <394572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394572#issuecomment-2766911405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like the yewtube expression should use `packageOverrides` to pin httpx to an older version.
