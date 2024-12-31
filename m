From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix build
Date: Tue, 31 Dec 2024 03:46:34 +0000
Message-ID: <368477.c2566107730@nixpkgs.nixlore.dev>
In-Reply-To: <368477@nixpkgs.nixlore.dev>
References: <368477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368477#issuecomment-2566107730
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe a clang update got rolled into the last staging. I'm hoping a maintainer more familiar with `aarch64-darwin` will have a better idea.

yes. last staging updated boost, gcc-13 -> gcc-14, and clang-x -> clang-19 (from 16 on darwin and 18 elsewhere).

+1 for opening a new issue as the failure is not in this package it is from: libossp-uuid [edit] which seems like an unnecessary dependency.
