From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Tue, 13 Feb 2024 23:18:54 +0000
Message-ID: <287873.c1942820473@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#issuecomment-1942820473
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't think that's the right place to discuss about the pro and cons about different secret management solutions.

I agree with that. However, if the main purpose of this PR is to enable secrets management, it can and should be reviewed for that. Is there another use case for forwarding the raw systemd options?
