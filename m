From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: 1.5.4 -> 1.5.7
Date: Mon, 16 Dec 2024 04:54:55 +0000
Message-ID: <365494.c2544595897@nixpkgs.nixlore.dev>
In-Reply-To: <365494@nixpkgs.nixlore.dev>
References: <365494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365494#issuecomment-2544595897
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM:

```
❯ nix run "github:nixos/nixpkgs/d3dc7a43cfb36c0ff2c48abb81d62a32d9557907#ts-warp" -- -h
Usage:
  ts-warp -T IP:Port -S IP:Port -H IP:Port -c file.ini -l file.log -v 0-4 -t file.act -d -p file.pid -f -u user -D -h

Version:
  TS-Warp-1.5.7

All parameters are optional:
  -T IP:Port        Local IP address and port for incoming Transparent requests; set -T 0:0 to disables it
  -S IP:Port        Local IP address and port for internal Socks5 server; set -S 0:0 to disables it
  -H IP:Port        Local IP address and port for internal HTTP server; set -H 0:0 to disables it
  -c file.ini       Configuration file, default: /nix/store/36h24imwdgnim4ljm8df83r2jm21q9ds-ts-warp-1.5.7/etc/ts-warp.ini

  -l file.log       Main log filename, default: /nix/store/36h24imwdgnim4ljm8df83r2jm21q9ds-ts-warp-1.5.7/var/log/ts-warp.log
  -v 0..4           Log verbosity level: 0 - off, default 3
  -t file.act       Active connections and traffic log

  -d                Daemon mode
  -p file.pid       PID filename, default: /nix/store/36h24imwdgnim4ljm8df83r2jm21q9ds-ts-warp-1.5.7/var/run/ts-warp.pid
  -f                Force start

  -u user           A user to run ts-warp, default: root. Note, this option has no effect on macOS
  -D 0..512         Deep Packet Inspections bypass fragment size. Default: 0 - disabled. Set any value, e.g., 2 to enable

  -h                This message
  ```

@NixOS/nixpkgs-merge-bot merge
