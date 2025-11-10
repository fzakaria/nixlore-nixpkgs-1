From: "dhkolf" <dhkolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Mon, 10 Nov 2025 19:26:17 +0000
Message-ID: <345965.c3513533483@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-3513533483
X-GitHub-Login: dhkolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I randomly noticed this issue, I am aware it is already pretty old.

- My local file, the file I downloaded from LuaRocks and the file I downloaded from my own website all have the hash `JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=`.
- The file for 2.8 is a static file.
- HTTPS is now (finally) active, in the next rockspec (which I will likely upload once Lua 5.5 is released) I will update the source URL to use HTTPS.

If there is anything I can do to help, please let me know (unfortunately I am not yet familiar with Nix).
