From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 08:10:49 +0000
Message-ID: <281805.c1911642596@nixpkgs.nixlore.dev>
In-Reply-To: <281805@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#issuecomment-1911642596
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The source code stipulates that a high score file `dopewars.sco` can be read and written by all users. I don't have a solution for this yet. Can someone with more experience please help me with this? In any case, you can start the game if you explicitly specify an alternative file when calling the program.

I reckon the source code should be patched to use a user-local directory for this.
