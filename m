From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/cloudflared-service: Add support for token based tunnels
Date: Tue, 20 May 2025 06:22:34 +0000
Message-ID: <404337.c2893101122@nixpkgs.nixlore.dev>
In-Reply-To: <404337@nixpkgs.nixlore.dev>
References: <404337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2893101122
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The token can also be provided through env, which has the advantage of not leaking it to ps. https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/configure-tunnels/cloudflared-parameters/run-parameters/#token - I supporting environment/environmentFile would give a lot more flexibility here.
