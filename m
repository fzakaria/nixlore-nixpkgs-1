From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmg: 0.5.5 -> 0.5.7
Date: Sun, 28 Jan 2024 19:26:16 +0000
Message-ID: <284124.c1913697312@nixpkgs.nixlore.dev>
In-Reply-To: <284124@nixpkgs.nixlore.dev>
References: <284124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284124#issuecomment-1913697312
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunatly, something about the update is causing a crash on startup.

I got this error after trying to test the changes on my system:

``
terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
  what():  filesystem error: recursive directory iterator cannot open directory: No such file or directory [/nix/store/zv4gsdpzdkpb3aynj3h9agk8wzzyrzj9-rmg-0.5.6//nix/store/zv4gsdpzdkpb3aynj3h9agk8wzzyrzj9-rmg-0.5.6/lib/RMG//Core]
Aborted (core dumped)
``

To be honest, I'm not sure what's causing the issue, as I don't know any C++. If anyone can track down the problem, please let me know!
