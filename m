From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Mon, 18 Nov 2024 23:17:25 +0000
Message-ID: <264578.c2484346759@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#issuecomment-2484346759
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with:
```sh
$ nix-shell -p 'mpv.override { scripts = [ mpvScripts.youtube-chat ]; }' --command "mpv https://www.youtube.com/watch?v=Ach8lgF6-AY"
```
then hit ``` ` ``` and type `script-binding load-chat`, you should see a diagnostic message and a few seconds later it'll render chat messages in the bottom of the window.

worked for me after applying the feedback above. @nbraud can you unblock?
