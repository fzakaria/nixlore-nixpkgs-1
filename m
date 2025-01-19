From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: fix bashreadline
Date: Sun, 19 Jan 2025 17:03:02 +0000
Message-ID: <328899.c2600944103@nixpkgs.nixlore.dev>
In-Reply-To: <328899@nixpkgs.nixlore.dev>
References: <328899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328899#issuecomment-2600944103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying the full path makes it work:


```
[nix-shell:~/.cache/nixpkgs-review/pr-328899-1]$ sudo bashreadline -s /nix/store/9jzrcxf9wi9yp679il6j6zh6cq81p4s9-readline-8.2p13/lib/libreadline.so.8
TIME      PID     COMMAND
18:02:36  304620  ls -la
18:02:37  304620  htop
```
