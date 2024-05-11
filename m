From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flet-client-flutter: update to 0.22.1, fix update script to be fully automatic
Date: Sat, 11 May 2024 17:36:14 +0000
Message-ID: <310889.c2105964776@nixpkgs.nixlore.dev>
In-Reply-To: <310889@nixpkgs.nixlore.dev>
References: <310889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310889#issuecomment-2105964776
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally, stuff working nice.

Only caveat, that is not packaging problem actually, is that bin/flet is both the Python library and the flutter client so keep this in mind in the nixpkgs-review shell because the flet command will very likely point to the flutter client.
