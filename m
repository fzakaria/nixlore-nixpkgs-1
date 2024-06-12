From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Wed, 12 Jun 2024 23:45:11 +0000
Message-ID: <317840.r2114405259@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#pullrequestreview-2114405259
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package part looks good. But the inconsistent use of `str` and `localRemoteSubmodule` types in the module can use some rework.
