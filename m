From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.1 -> 1.22.2
Date: Mon, 09 Sep 2024 23:18:54 +0000
Message-ID: <339891.c2339316145@nixpkgs.nixlore.dev>
In-Reply-To: <339891@nixpkgs.nixlore.dev>
References: <339891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339891#issuecomment-2339316145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you still have the store-path for hash `sha256-gXBBiDIIS0aW6qK37HcF0AuJOliblinznRVXoo6DV1s= ` in your store?

By now it is probably in the go cache. When cloning directly, it is known that the results are sometimes different and none deterministic. I don't think we need to invest to much time here especially because we have security fixes in the update.
