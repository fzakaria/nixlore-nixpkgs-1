From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sun, 22 Oct 2023 03:07:49 +0000
Message-ID: <262424.r1691358502@nixpkgs.nixlore.dev>
In-Reply-To: <262424@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#pullrequestreview-1691358502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was playing around with this. have some comments inline about just removing the patchelf and for loops in the install phase and modifying the inputs to autoPatchelfHook to get a nice rpath.

[edit] just posted the changes in a PR
