From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Tue, 01 Jul 2025 16:49:27 +0000
Message-ID: <394444.c3024798769@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3024798769
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be against introducing a cmake_3 to pin stuff that can't be upgraded, but the default should be 4.x. Both to stay up to date and to actually find (and count) the unfixed stuff.
Finding breaks would basically be either running this PR in a hydra jobset, or yoloing it and fixing during staging cycle. Either way it'd involve hydra.
