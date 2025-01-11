From: "TobTheRock" <TobTheRock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Sat, 11 Jan 2025 09:21:03 +0000
Message-ID: <365156.c2585169946@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-2585169946
X-GitHub-Login: TobTheRock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this appears to be a wayland issue.
When running:
```
XDG_SESSION_TYPE=x11 proton-mail
```
the app starts smoothly.
Hint: to enable verbose logging, run:
```
proton-mail --enable-logging --v=1
```
Unfortunately I couldn't find anything in the logs which could hint to the crash.
