From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-subtitle-lines: init at 0-unstable-2024-05-19
Date: Mon, 18 Nov 2024 23:54:50 +0000
Message-ID: <334694.c2484413731@nixpkgs.nixlore.dev>
In-Reply-To: <334694@nixpkgs.nixlore.dev>
References: <334694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334694#issuecomment-2484413731
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with
```
$ nix-shell -p 'mpv.override { scripts = [ mpvScripts.uosc mpvScripts.mpv-subtitle-lines ]; }'
$ mpv /path/to/media
```
then press ``` ` ``` and type `script-binding subtitle_lines/list_subtitles` 👍
