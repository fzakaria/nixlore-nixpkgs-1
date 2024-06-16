From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Sun, 16 Jun 2024 18:52:29 +0000
Message-ID: <320127.c2171810629@nixpkgs.nixlore.dev>
In-Reply-To: <320127@nixpkgs.nixlore.dev>
References: <320127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320127#issuecomment-2171810629
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not technically your fault, node2nix is not only adding your package to node-packages.nix, but also bumping all of them.

yes. And the update here is a problem. I think we should look into why newer version of these fails and how can we patch it. I knew this is a problem before your PR. I just didn't have time to look into it yet. It might be simple or it might be complex. That's hard to say without proper investigation into what the problem is.
