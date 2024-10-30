From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.158.2 -> 0.159.5
Date: Wed, 30 Oct 2024 19:01:25 +0000
Message-ID: <352420.c2448103361@nixpkgs.nixlore.dev>
In-Reply-To: <352420@nixpkgs.nixlore.dev>
References: <352420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352420#issuecomment-2448103361
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://zed.dev/blog/remote-development seems to work with direnv. zed-editor doesn't seem to like that `~/.ssh/config` is a symlink. Here's a workaround:

```sh
cd ~/.ssh
cp config config2
mv config2 config
chmod 600 config
```
