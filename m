From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.twisted: 24.10.0 -> 24.11.0
Date: Mon, 30 Dec 2024 15:44:31 +0000
Message-ID: <369414.c2565642530@nixpkgs.nixlore.dev>
In-Reply-To: <369414@nixpkgs.nixlore.dev>
References: <369414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369414#issuecomment-2565642530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of rebuilds is normally too high for master, but hydra is fairly idle and not being able to proxy http over UDS is a major road block for most apps using twisted.
