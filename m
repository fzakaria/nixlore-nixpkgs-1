From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: Crash on wayland when camera activated
Date: Fri, 04 Jul 2025 01:08:11 +0000
Message-ID: <421983.c3034099898@nixpkgs.nixlore.dev>
In-Reply-To: <421983@nixpkgs.nixlore.dev>
References: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983#issuecomment-3034099898
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `wemeet-xwayland` to share your camera.

That throws an error.

```
$ wemeet-xwayland
wemeet:WemeetSatrt
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #5:1:1]
 1 │ wemeet-xwayland 
   · ───────┬───────
   ·        ╰── core dumped with SIGABRT (6)
   ╰────
```
