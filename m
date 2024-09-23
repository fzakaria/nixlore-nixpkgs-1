From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.11.6 -> 2.12.1
Date: Mon, 23 Sep 2024 14:36:18 +0000
Message-ID: <343643.c2368477978@nixpkgs.nixlore.dev>
In-Reply-To: <343643@nixpkgs.nixlore.dev>
References: <343643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343643#issuecomment-2368477978
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deployed to my installation, works as expected

The tests ran successfully for you? They failed for me and ofborg.
I think I should patch out pytest-xdist.
