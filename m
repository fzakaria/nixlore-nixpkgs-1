From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.protobuf5: 5.27.2 -> 5.28.0
Date: Thu, 29 Aug 2024 11:28:29 +0000
Message-ID: <338157.r2268440134@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157#pullrequestreview-2268440134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

protobuf 4 used the source code from the protobuf package. With protobuf 5 this is no longer possible, so taking the version from it is not really necessary. See https://github.com/protocolbuffers/protobuf/commit/5722aeffcad72e9a335a3ec7985858dfa31477be for details

We should probably add a comment though, to sync the packages up.
