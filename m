From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prefect: add user to service
Date: Sun, 22 Jun 2025 18:02:24 +0000
Message-ID: <418961.c2994351869@nixpkgs.nixlore.dev>
In-Reply-To: <418961@nixpkgs.nixlore.dev>
References: <418961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418961#issuecomment-2994351869
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It has assets that need to change ownership on every update.

What does that mean? Doesn't systemd take care of `/var/lib/prefect` being owned by the correct user?
