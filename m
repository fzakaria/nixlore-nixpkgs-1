From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dune-configurator: workaround clang arg order bug
Date: Sat, 16 Nov 2024 09:46:29 +0000
Message-ID: <356054.c2480496728@nixpkgs.nixlore.dev>
In-Reply-To: <356054@nixpkgs.nixlore.dev>
References: <356054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356054#issuecomment-2480496728
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't work for non-wrapped gcc which requires the lib after the file name.
