From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 7.0.3 -> 7.1
Date: Mon, 04 Dec 2023 01:30:31 +0000
Message-ID: <262276.c1837699686@nixpkgs.nixlore.dev>
In-Reply-To: <262276@nixpkgs.nixlore.dev>
References: <262276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262276#issuecomment-1837699686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval failure is probably because texinfo is so deep into the tree and causes to many rebuilds.

@ofborg eval
