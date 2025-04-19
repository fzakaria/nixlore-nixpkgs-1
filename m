From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: doesn't work with prism
Date: Sat, 19 Apr 2025 10:14:50 +0000
Message-ID: <395288.c2816644874@nixpkgs.nixlore.dev>
In-Reply-To: <395288@nixpkgs.nixlore.dev>
References: <395288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395288#issuecomment-2816644874
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now with updated flake on unstable, i found a workaround to this by launching prism itself in gamescope using 

```
gamescope -- prismlauncher
```

in terminal and launching an instance from there, however a handful of issues arise such as `--force-grab-cursor` not working at all and gamescope's keybinds also being nonfunctional
