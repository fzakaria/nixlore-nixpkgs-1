From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Thu, 16 Oct 2025 18:07:38 +0000
Message-ID: <409348.c3412174299@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-3412174299
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've set systemd.services.glance.serviceConfig.Restart = "on-failure"; in my configuration, not sure why it's not set in the module.

Somehow I didn't know about it (even though it's widely used in docker, systemd and nixpkgs), I opened a PR, thanks for your idea!

I think we should keep this issue open for tracking purposes of the root cause.
