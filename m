From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: 2.73 -> 2.74
Date: Sun, 09 Mar 2025 23:53:18 +0000
Message-ID: <386998.c2709141112@nixpkgs.nixlore.dev>
In-Reply-To: <386998@nixpkgs.nixlore.dev>
References: <386998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386998#issuecomment-2709141112
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all `passthru.tests` build for me; one of them is `squid`, marked as insecure -- i'm guessing that's what r-ryantm means by "Caution: A test defined in passthru.tests did not pass."  (perhaps the passthru test of building `squid` should be removed from libcap).
