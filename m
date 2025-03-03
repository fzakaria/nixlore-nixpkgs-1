From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 09:09:04 +0000
Message-ID: <386453.r2652864613@nixpkgs.nixlore.dev>
In-Reply-To: <386453@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#pullrequestreview-2652864613
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The software seems to be unmaintained (last update 2 years ago, with Github issues not being addressed since 2019), I would strongly suggest not to include this in `nixpkgs`, as it may become a maintenance issue going forward.

(We tend to drop packages as soon as they become unmaintained)
