From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Wed, 28 May 2025 21:33:23 +0000
Message-ID: <411351.c2917668422@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-2917668422
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be fixed by: [#409178](https://github.com/NixOS/nixpkgs/pull/409178)

that just updates the server to the compatible version version. the declaration of the webadmin resources is still not correct since 0.11.x, i did override that manually in my config to mitigate.

Sadly removing the extra config node results in a infinite recursion.
