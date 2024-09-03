From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: 20240816 -> 20240830
Date: Tue, 03 Sep 2024 18:50:45 +0000
Message-ID: <338253.c2327197969@nixpkgs.nixlore.dev>
In-Reply-To: <338253@nixpkgs.nixlore.dev>
References: <338253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338253#issuecomment-2327197969
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao, good catch regarding `postPatch` that was a sloppy oversight on my part. As for `installPhase`, pretty sure it's needed. Package doesn't build without it. 

I'm no CMake expert, but pretty sure this package's CMake config doesn't contain any install instructions or whatever.
