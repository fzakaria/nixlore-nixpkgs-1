From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy: add oidc-issuer-url flag
Date: Tue, 16 Apr 2024 04:55:19 +0000
Message-ID: <303224.c2058226874@nixpkgs.nixlore.dev>
In-Reply-To: <303224@nixpkgs.nixlore.dev>
References: <303224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303224#issuecomment-2058226874
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break oauth2_proxy for every existing user with the message:

 ```
 error: The option `nodes.machine.services.oauth2_proxy.oidcIssuerUrl' is used but not defined.
 ```
 
 Is that intentional? If so, I think a release note with migration instructions is warranted.
