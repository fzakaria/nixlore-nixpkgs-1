From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Sun, 13 Jul 2025 21:04:43 +0000
Message-ID: <423898.c3067300643@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3067300643
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: I just learned that ddclient supports multiple protocols (https://ddclient.net/protocols.html#using-multiple-protocols), which means that a single secretsFile (and existing extraConfig!) is a bad fit. I guess the whole module could use a rewirte :-)

Xref: https://github.com/nixos/nixpkgs/issues/354117
