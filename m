From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: fix build with clang 15+
Date: Mon, 23 Oct 2023 07:22:01 +0000
Message-ID: <262809.c1774576741@nixpkgs.nixlore.dev>
In-Reply-To: <262809@nixpkgs.nixlore.dev>
References: <262809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262809#issuecomment-1774576741
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to update this library to some [random commit](https://dont-ship.it/). Maybe there's a way to fix this clang16 issue while still using a tagged release.
Also this change should go to the staging
