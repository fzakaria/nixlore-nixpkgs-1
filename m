From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 19 Jul 2025 10:44:24 +0000
Message-ID: <329496.c3092271647@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-3092271647
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/head#nixosTests.lemurs
/nix/store/wd6ini98mgp474mfwj56lgmb5v73azi3-vm-test-run-lemurs

[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/head#nixosTests.lemurs-xorg
/nix/store/qxf2fyby7627i7drafs7a98n4skfx3vy-vm-test-run-lemurs-xorg

[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/head#nixosTests.lemurs-wayland
/nix/store/0srhl4hmfs97bmqn79mnd1wxnvpj8kgz-vm-test-run-lemurs-wayland

[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/head#nixosTests.lemurs-xorg-script
/nix/store/yhyp3vrnnp0fiq93mja075k8ynzqdscq-vm-test-run-lemurs-xorg-script

[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/329496/head#nixosTests.lemurs-wayland-script
/nix/store/l9wnky4s1wvrs0w16nwg0kcq9ck1cgyw-vm-test-run-lemurs-wayland-script
```
