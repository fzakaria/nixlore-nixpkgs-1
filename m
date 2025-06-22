From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 16:44:55 +0000
Message-ID: <418904.c2994312016@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904#issuecomment-2994312016
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, there is a different issue. It seems that NGINX is serving the wrong certificate but the data is for the right server.
