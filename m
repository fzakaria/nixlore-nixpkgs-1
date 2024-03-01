From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corretto build fails on macos
Date: Fri, 01 Mar 2024 07:40:55 +0000
Message-ID: <290341.c1972678108@nixpkgs.nixlore.dev>
In-Reply-To: <290341@nixpkgs.nixlore.dev>
References: <290341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290341#issuecomment-1972678108
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atl-nick Could you maybe share how you managed to fix the `autoconf` issue? I have added `which` [to the path](https://github.com/NixOS/nixpkgs/pull/290808/files#diff-8b664efd1b4725d97e8b6289c5dd58106d339b8999825395579c557f1598d00dR31) but it still gives [this error.](https://logs.ofborg.org/?key=nixos/nixpkgs.290808&attempt_id=f2d16d9a-48e6-4a0d-8e5d-43c9b6202004).
