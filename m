From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Mon, 18 Nov 2024 16:50:38 +0000
Message-ID: <356468.c2483583368@nixpkgs.nixlore.dev>
In-Reply-To: <356468@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#issuecomment-2483583368
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will split some of the changes in this PR in another one, focused to implement the `--target-host` and `--build-host`, since if I put everything in the same PR this would be another >1000 lines review (not that I can't guarantee that the remote hosts PR will not be a >1000 lines PR, but at least it will be a PR only for that).
