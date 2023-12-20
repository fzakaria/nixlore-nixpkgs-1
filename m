From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 10.6.0 -> 11.0.0
Date: Wed, 20 Dec 2023 21:07:01 +0000
Message-ID: <273460.c1865138779@nixpkgs.nixlore.dev>
In-Reply-To: <273460@nixpkgs.nixlore.dev>
References: <273460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273460#issuecomment-1865138779
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't be necessary. `nixpkgs-update` handles `npmDepsHash` (although the implementation was buggy, which my now-merged PR fixed)
