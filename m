From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: `recommendedProxyConfig` confusion around `proxy_set_header`
Date: Wed, 26 Feb 2025 01:00:21 +0000
Message-ID: <385131.c2683630176@nixpkgs.nixlore.dev>
In-Reply-To: <385131@nixpkgs.nixlore.dev>
References: <385131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385131#issuecomment-2683630176
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should `proxy_set_header Connection "";` be moved inside `recommendedProxyConfig ` so it will be picked up regardless of which of the `recommendedProxySettings` the user enables?

Thanks for reporting this. Yes, clearing the Connection header should also be done in locations as well. I agree that moving it to `recommendedProxyConfig` is probably the preferable solution here. PR is welcome if you want to fix this! 😃
