From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: move Connection header to have it for http and location blocks
Date: Thu, 27 Feb 2025 18:31:11 +0000
Message-ID: <385322.c2688781305@nixpkgs.nixlore.dev>
In-Reply-To: <385322@nixpkgs.nixlore.dev>
References: <385322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385322#issuecomment-2688781305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably move the websocket settings below recommendedProxyConfig. Then the Connection Header should be overwritten, no?
