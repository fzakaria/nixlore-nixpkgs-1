From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.48.0 -> 1.49.2
Date: Mon, 18 Nov 2024 02:36:54 +0000
Message-ID: <344438.c2481811464@nixpkgs.nixlore.dev>
In-Reply-To: <344438@nixpkgs.nixlore.dev>
References: <344438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344438#issuecomment-2481811464
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on aarch64-darwin:
> 
> ```
> not ok 52 - fs_event_watch_delete_dir
> # exit code 6
> # Output from process `fs_event_watch_delete_dir`:
> # Assertion failed in test/test-fs-event.c on line 154: `status == 0` (-24 == 0)
> ```

fixed by https://github.com/NixOS/nixpkgs/pull/356841
