From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-ffmpeg fails to build: Unknown option "--enable-libaribcaption".
Date: Sat, 13 Jan 2024 14:58:32 +0000
Message-ID: <280645.c1890480180@nixpkgs.nixlore.dev>
In-Reply-To: <280645@nixpkgs.nixlore.dev>
References: <280645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280645#issuecomment-1890480180
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `version` in that part of the code comes from ffmpeg_6-full. It's also not the issue:

```
nix-repl> lib.versionAtLeast "6.0-7" "6.1"
false
```
