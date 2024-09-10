From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Tue, 10 Sep 2024 15:27:45 +0000
Message-ID: <339631.c2341257320@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#issuecomment-2341257320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhhh, we no longer build it directly from protobuf and just use the pypi download. So I would just use pkgs.protobuf and test if that works.
