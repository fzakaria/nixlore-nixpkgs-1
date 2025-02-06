From: "imvaskel" <imvaskel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Thu, 06 Feb 2025 04:39:49 +0000
Message-ID: <379104.c2638807373@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2638807373
X-GitHub-Login: imvaskel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge the registration method used (pid) is standard for polkit agents, I can add a way to configure the agent to use the XDG_SESSION_ID registration method but this feels more of a regression on the Nix side.
