From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: add setup hook script to unpack DMG files
Date: Fri, 23 Feb 2024 14:46:36 +0000
Message-ID: <289900.c1961463055@nixpkgs.nixlore.dev>
In-Reply-To: <289900@nixpkgs.nixlore.dev>
References: <289900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289900#issuecomment-1961463055
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @SuperSandro2000, to review this PR and provide helpful comments.

Possibly I misunderstood your comment, if I did, please excuse me.
I'm a bit confused about you saying this PR is *just* 101-500 rebuilds. Yet I asked whether this PR currently addressing **staging** could be merged to master.
I assumed that a change to something as "low-level" as `undmg` would be better merged to `staging`.

To my knowledge `hdiutil` is installed by default, but I'll double check with a clean install in a VM to be sure. Can you point me to documentation or examples regarding the system features you mentioned? That would be helpful. 🙂
