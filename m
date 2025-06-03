From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: enable Geopoly, Math functions and RBU extensions
Date: Tue, 03 Jun 2025 08:32:56 +0000
Message-ID: <403958.c2934128176@nixpkgs.nixlore.dev>
In-Reply-To: <403958@nixpkgs.nixlore.dev>
References: <403958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403958#issuecomment-2934128176
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ofborg already built sqlite on x86 and ARM Linux. So I suppose it would be useful to build sqlite on Darwin, but that apparently rebuilds the entire stdenv, which will easily take a few hours.

FWIW I would have merged this PR long ago, if it wasn't created by me. (I try to avoid self-merges.)
