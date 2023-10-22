From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: work around permissions error on `postgresql_15`
Date: Sun, 22 Oct 2023 18:44:18 +0000
Message-ID: <262741.r1691476057@nixpkgs.nixlore.dev>
In-Reply-To: <262741@nixpkgs.nixlore.dev>
References: <262741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262741#pullrequestreview-1691476057
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We're defaulting to a new major version of postgres, so close before release? That's an interesting maintenance choice ...

Thanks for catching this right away!

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
