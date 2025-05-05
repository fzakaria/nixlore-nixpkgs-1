From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Mon, 05 May 2025 11:26:07 +0000
Message-ID: <404337.c2850693792@nixpkgs.nixlore.dev>
In-Reply-To: <404337@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2850693792
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually dont use the cloudflare module (or cloudflare, for that matter). But here are some things that came to my mind:
1. please provide an option to specify the token via a file
2. assert that the credentialsfile and the token are not used at the same time
