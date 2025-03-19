From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.4.1 -> 3.5.0
Date: Wed, 19 Mar 2025 04:49:06 +0000
Message-ID: <390559.c2735322507@nixpkgs.nixlore.dev>
In-Reply-To: <390559@nixpkgs.nixlore.dev>
References: <390559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390559#issuecomment-2735322507
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: this update changes the default auth type from "none" -> "denyall"

I secure the endpoint using tailscale and was utilising the prior default of no authentication and was surprised by the change and failure of `vdirsyncer` sync.

setting:

`services.radicale.settings.auth.type = "none";`

restores the prior behaviour, and resolves for me.
