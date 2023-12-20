From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: ensure latest plugins are used
Date: Wed, 20 Dec 2023 19:20:20 +0000
Message-ID: <275520.c1865010868@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520#issuecomment-1865010868
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO modifying the users' configuration is a quite ugly hack to fix this. I would prefer to patch claws-mail itself to be able to load modules relative to its install directory. What do you think?
