From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evremap: init at 0-unstable-2024-06-17, nixos/evremap: init module
Date: Sat, 09 Nov 2024 11:47:03 +0000
Message-ID: <352720.r2425298573@nixpkgs.nixlore.dev>
In-Reply-To: <352720@nixpkgs.nixlore.dev>
References: <352720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352720#pullrequestreview-2425298573
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes LGTM. I wasn't able to test this locally as the service crashed with the following output:
```
Nov 09 12:46:07 andromeda systemd[1]: Started evremap - keyboard input remapper.
Nov 09 12:46:07 andromeda evremap-start[264240]: [2024-11-09T11:46:07Z WARN  evremap] Short delay: release any keys now!
Nov 09 12:46:09 andromeda evremap-start[264240]: Error: creating UInputDevice from /dev/input/event0
Nov 09 12:46:09 andromeda evremap-start[264240]: Caused by:
Nov 09 12:46:09 andromeda evremap-start[264240]:     Permission denied (os error 13)
Nov 09 12:46:09 andromeda systemd[1]: evremap.service: Main process exited, code=exited, status=1/FAILURE
Nov 09 12:46:09 andromeda systemd[1]: evremap.service: Failed with result 'exit-code'.
lines 31-101/101 (END)
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352720`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- evremap

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- evremap

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- evremap
