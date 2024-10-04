From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 400 error when immich client interacts with immich server.
Date: Fri, 04 Oct 2024 21:31:40 +0000
Message-ID: <346275.c2394698373@nixpkgs.nixlore.dev>
In-Reply-To: <346275@nixpkgs.nixlore.dev>
References: <346275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346275#issuecomment-2394698373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure to set `proxyWebsockets = true` in your nginx config.
