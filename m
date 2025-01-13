From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimripper: init at 3.0.2
Date: Mon, 13 Jan 2025 16:10:59 +0000
Message-ID: <350452.c2587549999@nixpkgs.nixlore.dev>
In-Reply-To: <350452@nixpkgs.nixlore.dev>
References: <350452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350452#issuecomment-2587549999
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to rip an audio CD (encode to opus) results in
```
*** buffer overflow detected ***: terminated
zsh: abort (core dumped)  /nix/store/3cqdzghd5ddrsv1fmj331c2s7465qwlz-grimripper-3.0.2/bin/grimripper
```
