From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix nvim-treesitter grammars update
Date: Mon, 16 Oct 2023 13:12:21 +0000
Message-ID: <261391.c1764458462@nixpkgs.nixlore.dev>
In-Reply-To: <261391@nixpkgs.nixlore.dev>
References: <261391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261391#issuecomment-1764458462
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it could be due to the black formatter.
What if 
```
                textwrap.dedent(
                    """
```
becomes
```
                textwrap.dedent("""
```
as it used to be ? we can do this in another PR but I think you want to merge your plugin update PR
