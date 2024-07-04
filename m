From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-8.10.7: use libffi-3.3
Date: Thu, 04 Jul 2024 13:41:01 +0000
Message-ID: <324386.c2209032312@nixpkgs.nixlore.dev>
In-Reply-To: <324386@nixpkgs.nixlore.dev>
References: <324386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324386#issuecomment-2209032312
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change is incomplete. It looks like you only edited the function arguments but not the usage sites of the variables? But maybe I am misunderstanding.
