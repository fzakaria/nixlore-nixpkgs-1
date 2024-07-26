From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 00:11:30 +0000
Message-ID: <318226.c2251610216@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2251610216
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated cmake patch so to add `NIXPKGS_CMAKE_PREFIX_PATH` which is like `CMAKE_PREFIX_PATH` but not searched for programs. see https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692178772

~commits need to be squashed~
