From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sat, 31 May 2025 08:55:02 +0000
Message-ID: <265771.r2883726560@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#pullrequestreview-2883726560
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested against NVIDIA driver `570.153.02`

Builds and runs basically as expected. As with all Tauri apps, `WEBKIT_DISABLE_DMABUF_RENDERER=1` allows it to actually open on my hardware

Only issue I came across is again, WebRTC. No errors this time, I am just forever stuck at "RTC connecting". Based on previous conversations here (and the lack of errors), this is most likely an upstream bug in either Dorion or webkitgtk itself, and not our packaging. I also assume this doesn't work currently anyways(?) in the binary build

I think this is in the best state we'll get right now. Thanks for you work, @nyabinary!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 265771`
Commit: `2f51cb1f8f65c7e0a6f7a8006e88dfd50fc9746f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dorion

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
