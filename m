From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 10.3.0 -> 10.4.0
Date: Sun, 15 Oct 2023 17:24:03 +0000
Message-ID: <261238.c1763453345@nixpkgs.nixlore.dev>
In-Reply-To: <261238@nixpkgs.nixlore.dev>
References: <261238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261238#issuecomment-1763453345
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg's `aarch64-linux` build failed due to a timeout when building electron 27 (it was so close to finished, too...). Might want to wait until that's cached, then trigger a rebuild.
