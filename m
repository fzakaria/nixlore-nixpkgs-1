From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add partlabel option
Date: Sat, 16 Mar 2024 21:59:50 +0000
Message-ID: <296438.r1941336747@nixpkgs.nixlore.dev>
In-Reply-To: <296438@nixpkgs.nixlore.dev>
References: <296438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296438#pullrequestreview-1941336747
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> We can also forgo adding this option and instead address the confusion of the options with clearer descriptions.

I agree. The `device` option can be used for `/dev/disk/by-*` style paths. Is that perhaps not documented properly?
