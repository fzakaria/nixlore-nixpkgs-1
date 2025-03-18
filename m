From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Tue, 18 Mar 2025 02:26:53 +0000
Message-ID: <355893.c2731421003@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2731421003
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope it can help
```
❯ nix-store --query --referrers-closure /nix/store/i42n7r4plk72wj5bnv2ccnmbgnpql0j4-nixos-generate-config/
/nix/store/i42n7r4plk72wj5bnv2ccnmbgnpql0j4-nixos-generate-config
/nix/store/c9fhs7bqkachblcryiaip10q35vszz4k-system-path
/nix/store/vzmxb69dnzf0kb7psik5279b25f9a6jc-X-Restart-Triggers-polkit
/nix/store/19bm23g7qr6c21vf95ghqlq3hd677449-unit-polkit.service
/nix/store/gc3pr3d8022xpcb0kfbs3hvzsv39i9z6-dbus-1
/nix/store/590qvh42a7q6ipkih69m1rj3qikf0mnq-X-Restart-Triggers-dbus
/nix/store/xr4v9296n5sk9g45n8gji2w4kq6pxwii-unit-dbus.service
/nix/store/pgw1q4zg2r4s5bg42vz5l5r0s6nvbb4v-user-units
/nix/store/87zfz49g4c9pfqr799a1qi7rb48xcp85-unit-dbus.service
/nix/store/y01dhpw5i6paai1jlbw16crp12yw06jr-unit-accounts-daemon.service
/nix/store/zmwq9dgp59czbc23gizb671ihg4wyif7-system-units
/nix/store/a48f3wmnlwv30dqlvsv9da895i1v1z73-etc
/nix/store/4hij6p3wfd1f1jdhbir0xv7n3yaj8wsm-nixos-system-a7-25.05.20250318.317736b

❯ nix-store --query --references /nix/store/i42n7r4plk72wj5bnv2ccnmbgnpql0j4-nixos-generate-config/
/nix/store/57rayvb28n66prgyavcbz2kk1qv3zydw-systemd-257.3
/nix/store/grcrzm31kv0y73q1p565niaaca5dn2xp-perl-5.40.0-env
/nix/store/ssw00442c7waswgxwhmd2wg7vzwhx2sj-btrfs-progs-6.13
```
