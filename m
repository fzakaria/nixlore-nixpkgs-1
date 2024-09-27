From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: fix problem to connect gogs to postgres
Date: Fri, 27 Sep 2024 18:59:57 +0000
Message-ID: <290628.c2379884004@nixpkgs.nixlore.dev>
In-Reply-To: <290628@nixpkgs.nixlore.dev>
References: <290628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290628#issuecomment-2379884004
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL supports SSL. So why does the connection not work? Can this be fixed differently, so that the connection is made **with** SSL?
