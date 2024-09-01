From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[24.05]_backport_gradle:_8.7_=E2=86=92_8.8?=
Date: Sun, 01 Sep 2024 09:39:42 +0000
Message-ID: <338608.c2323257803@nixpkgs.nixlore.dev>
In-Reply-To: <338608@nixpkgs.nixlore.dev>
References: <338608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338608#issuecomment-2323257803
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu : My motivations behind this backport is upgrading `react-native` to version `0.75` and `react-native` requires `gradle 8.8` 
ref -> https://github.com/facebook/react-native/blob/a276df4d2a2c7c658bdf892d121b44886ba22202/packages/helloworld/android/gradle/wrapper/gradle-wrapper.properties#L3

We use `nixpkgs` release `23-11` and are currently planning to upgrade to `nixpkgs` release `23-04` release.
Hence the backprort PR.
ref -> https://github.com/status-im/status-mobile/blob/97d4edcf30a1b34f48a6bfae80488cf496638bea/nix/pkgs.nix#L9-L14

What are your reasons for blocking this version bump?
