From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: fix problem to connect gogs to postgres
Date: Fri, 27 Sep 2024 22:48:06 +0000
Message-ID: <290628.c2380246036@nixpkgs.nixlore.dev>
In-Reply-To: <290628@nixpkgs.nixlore.dev>
References: <290628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290628#issuecomment-2380246036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we have proper ssl connection support in the nixos postgres module as we primarily use socket authentication.

Also gogs is really badly maintained and probably everyone should switch to gitea or forgejo.
