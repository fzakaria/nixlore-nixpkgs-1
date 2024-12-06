From: "skrhlm" <skrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Fri, 06 Dec 2024 13:32:40 +0000
Message-ID: <355486.c2523266100@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2523266100
X-GitHub-Login: skrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running
> 
> ```
> sudo xcode-select --reset
> sudo xcode-select --switch /Library/Developer/CommandLineTools
> ```
> 
> fixed the issue for me. Now I have both `/private/var/select/developer_dir` and `/private/var/db/xcode_select_link` on my system, and git is back to normal on my devShells :)

this was the only search result on google for `"error: tool 'git' not found"` - and your comment solved my issue. thanks.
