From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meilisearch complains about incorrect "read-only file system" and exhibits unexpected behaviour
Date: Fri, 27 Dec 2024 22:34:17 +0000
Message-ID: <368611.c2564071128@nixpkgs.nixlore.dev>
In-Reply-To: <368611@nixpkgs.nixlore.dev>
References: <368611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368611#issuecomment-2564071128
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The private thing is because of dynamic user

We might just need to explicitly add write permissions to that path.

Very similar to what happened in https://github.com/NixOS/nixpkgs/pull/368475

Do you know how to make and test a similar change ?
