From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymsg_workspace: init at 0.1.1
Date: Sun, 11 May 2025 16:42:18 +0000
Message-ID: <406209.r2831443049@nixpkgs.nixlore.dev>
In-Reply-To: <406209@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209#pullrequestreview-2831443049
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution of your own package, welcome to nixpkgs! While I don't know whether someone wants to merge this, I will judge this PR purely on its code.

I have some nits, and one blocker: your commit should be split into two:
```
maintainers: add berezowski
swaymsg_workspace: init at 0.1.1
```
Also, just so you know, Github likes it (i.e. they actually know how to _parse_ your version number) when you make releases with a tag following the `vX.Y.Z` format. If you were to do that, you'd need to reflect it here, of course.

Builds and runs. I get the following error, but only because I'm not on sway:
```
$ ./results/swaymsg_workspace-x86_64-linux/bin/swaymsg_workspace

thread 'main' panicked at src/ipcadapter.rs:345:13:
IPC Connection failed
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406209`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swaymsg_workspace
