From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Fri, 26 Dec 2025 19:19:26 +0000
Message-ID: <380493.c3693263639@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-3693263639
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/minecraft-linux/mcpelauncher-manifest/issues/1511 (https://github.com/minecraft-linux/mcpelauncher-manifest/issues/1536) was the bug I was facing.

Simplest solution was to sticking to `1.21.114.1` version of minecraft. Read issue 1511 for a possible fix for versions after that, eg. 1.21.130.3. (I couldn't get it to work)
