From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: just: enable completions for other shell types
Date: Sun, 06 Apr 2025 19:34:07 +0000
Message-ID: <396359.c2781599145@nixpkgs.nixlore.dev>
In-Reply-To: <396359@nixpkgs.nixlore.dev>
References: <396359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396359#issuecomment-2781599145
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__Edit:__ On my system there actually are two folders added by default:

```
❯ echo $env.NU_LIB_DIRS
╭───┬───────────────────────────────────────────╮
│ 0 │ /home/me/.config/nushell/scripts          │
│ 1 │ /home/me/.local/share/nushell/completions │
╰───┴───────────────────────────────────────────╯
```
You'd still have to include them in the `config.nu` file. Which seems to fall more into home-manager's responsibilities...

~~No, there doesn't seem to be a static folder that nu checks for completion scripts. I was thinking about extending the `NU_LIB_DIRS` value with a folder that includes nixpkgs nushell completions.~~ A more detailed example can be found here:

https://github.com/nushell/nushell/discussions/10907#discussioncomment-7444862
