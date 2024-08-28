From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] libcapsule: init at 0.20240806.0; libglcapsule: init; libGL: point to libglcapsule and make supporting changes
Date: Wed, 28 Aug 2024 18:28:47 +0000
Message-ID: <337995.c2316003882@nixpkgs.nixlore.dev>
In-Reply-To: <337995@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995#issuecomment-2316003882
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'm a bit confused about the purpose of libglcapsule, since we already have libglvnd, which is more or less fixing the same problem.~

Edited: https://people.collabora.com/~vivek/libcapsule.pdf is very informative! "Call an isolated set of libraries a capsule" do sound like a good solution.
