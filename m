From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 08:09:32 +0000
Message-ID: <341237.c2345556996@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2345556996
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To put it into a code example, this would fail currently, but is fixed with the patch:

```
export CHICKEN_INSTALL_REPOSITORY=$HOME/.local/chicken/eggs
export CHICKEN_REPOSITORY_PATH=$HOME/.local/chicken/eggs
chicken-install utf8
```
