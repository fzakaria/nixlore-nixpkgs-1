From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 15 Feb 2024 09:57:46 +0000
Message-ID: <288992.c1945735161@nixpkgs.nixlore.dev>
In-Reply-To: <288992@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#issuecomment-1945735161
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, once you followed the above instructions, if later you want to change stuff in your derivation, instead of doing a commit + squash, just commit with:
```
$ git commit -a --amend --no-edit
```
and it will modify the last commit directly (then, force push)
