From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodejs: refactor package
Date: Wed, 14 Aug 2024 17:08:11 +0000
Message-ID: <334662.c2289342706@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662#issuecomment-2289342706
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95, FYI this PR also reverts f5846d25a1335267bc8bad633ffcbdf2109b18dc because I haven’t seen these tests fail on non-Darwin platforms, hence they were under `lib.optionals stdenv.buildPlatform.isDarwin`. I’ve updated the comment above them to clarify this. Please let me know if there are actually ofborg/hydra failures because of them.
