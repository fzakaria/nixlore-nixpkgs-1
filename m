From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.twitch-chat: refactor
Date: Mon, 10 Mar 2025 15:19:05 +0000
Message-ID: <388458.r2671364693@nixpkgs.nixlore.dev>
In-Reply-To: <388458@nixpkgs.nixlore.dev>
References: <388458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388458#pullrequestreview-2671364693
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM.

I have also tested this PR. Note that the hash of the file passed via `--script` does not even change:

```
/nix/store/ncnpq4hxzihhzyrlw91aykn9xvx1y17b-twitch-chat-0-unstable-2024-06-23/share/mpv/scripts/twitch-chat.lua
```

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
