From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mir,mir_2_15: Fix builds, modernise & fix VM tests
Date: Tue, 21 Jan 2025 13:28:36 +0000
Message-ID: <374873.c2604739405@nixpkgs.nixlore.dev>
In-Reply-To: <374873@nixpkgs.nixlore.dev>
References: <374873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374873#issuecomment-2604739405
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374873`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lomiri.lomiri
- lomiri.lomiri-session

  :white_check_mark: 8 packages built:

- lomiri.qtmir
- lomiri.qtmir.dev
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway

---

`lomiri.lomiri` has dependencies that are FTBFS on master, `lomiri.lomiri-session` depends on `lomiri.lomiri`. Going ahead with merging this already, since it's blocking running reviews for most Lomiri packages.
