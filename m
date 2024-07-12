From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3-mono: fix scons override python3 argument
Date: Fri, 12 Jul 2024 05:55:06 +0000
Message-ID: <326478.c2224786034@nixpkgs.nixlore.dev>
In-Reply-To: <326478@nixpkgs.nixlore.dev>
References: <326478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326478#issuecomment-2224786034
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not going to finish anyway, it'll try to build an stdenv, and the eval checks need the base branch to also eval.
