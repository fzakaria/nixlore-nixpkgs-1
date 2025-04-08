From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: Add libGL as a LD library for JetBrains IDEs
Date: Tue, 08 Apr 2025 14:19:23 +0000
Message-ID: <397059.c2786616270@nixpkgs.nixlore.dev>
In-Reply-To: <397059@nixpkgs.nixlore.dev>
References: <397059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397059#issuecomment-2786616270
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the IDEs build and launch correctly still... which is one of the only things I could test. I don't have Github education activated anymore, but webstorm is both free and included in the supported IDEs for the Junie plugin, which also seems to be working.

Here it is in webstorm:
![image](https://github.com/user-attachments/assets/827a1e81-4423-49e9-9235-bf803b04b02a)

As you can see the fractional scaling is a bit messed up, but this almost always happens on non-wayland native programs, so that's not this PR's concern.

Also the writerside build seems to be expired, but again, that's for another time.

Also the AI agent popped up automatically and it also seems to be working as intended.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397059`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
