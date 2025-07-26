From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 26 Jul 2025 11:15:31 +0000
Message-ID: <397611.c3121635236@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3121635236
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every released version of Yosys since Yosys ~~0.52~~ 0.54 is unsuitable for building Amaranth code due to [this bug](https://github.com/YosysHQ/yosys/pull/5182). All Amaranth packages will be broken as a result of merging this PR.

The versions of Yosys that are able to correctly translate Amaranth code are 0.53 or current HEAD.
