From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly 2024.11.18 (and therefore watchman) stopped compiling on darwin
Date: Fri, 27 Dec 2024 10:27:36 +0000
Message-ID: <368501.c2563556814@nixpkgs.nixlore.dev>
In-Reply-To: <368501@nixpkgs.nixlore.dev>
References: <368501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368501#issuecomment-2563556814
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, for some reason I thought that `2024.11.8` didn't have the `char_types` issue, bummer. a fix + update is already in staging: https://github.com/NixOS/nixpkgs/pull/362234 but probably will take 2-4 weeks to make it into master.
