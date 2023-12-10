From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 21:09:16 +0000
Message-ID: <273383.r1774095899@nixpkgs.nixlore.dev>
In-Reply-To: <273383@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#pullrequestreview-1774095899
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Hardware not strong enough to run `nixpkgs-review`)

Builds on aarch64-linux, `--help` output works. My Wayland compositor of choice doesn't implement the interface this needs though,  so I can't test functionality. :slightly_frowning_face:
```
↪ /nix/store/r0082i0c85p965f4mxl7gb2iw2pqnbsw-wl-gammarelay-rs-0.3.2/bin/wl-gammarelay-rs
Error: global with interface "zwlr_gamma_control_manager_v1" not found
```
