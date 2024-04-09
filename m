From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Tue, 09 Apr 2024 09:03:42 +0000
Message-ID: <300573.c2044501374@nixpkgs.nixlore.dev>
In-Reply-To: <300573@nixpkgs.nixlore.dev>
References: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573#issuecomment-2044501374
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300573` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- bisq-desktop
- bluej
- cryptomator
- ganttproject-bin
- greenfoot
- jabref
- openjfx11 (javaPackages.openjfx11)
- openjfx (javaPackages.openjfx17 ,openjfx17)
- openjfx19 (javaPackages.openjfx19)
- openjfx20 (javaPackages.openjfx20)
- openjfx21 (javaPackages.openjfx21)
- openjfx22 (javaPackages.openjfx22)
- maptool
- mcaselector
- microsoft-identity-broker
- moneydance
- ns-usbloader
- olvid
- pattypan
- pdfsam-basic
- quark-goldleaf
- scenebuilder
- scenic-view
- sparrow
- sparrow-unwrapped

(Note that this is from the first version, with webkit enable on all openjfx derivations.)
