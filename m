From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wofi-emoji] line 5: wtype: command not found
Date: Sat, 06 Apr 2024 00:48:31 +0000
Message-ID: <301907.c2040833057@nixpkgs.nixlore.dev>
In-Reply-To: <301907@nixpkgs.nixlore.dev>
References: <301907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301907#issuecomment-2040833057
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even through wtype is listed as a dependency in wofi-emoji, wofi-emoji is [only a binary with emojis](https://github.com/Zeioth/wofi-emoji/blob/master/build.sh) but I might be wrong, it still built without it through, but I'm not a user of Wayland nor wofi-emoji so please let me know if it is really needed.
