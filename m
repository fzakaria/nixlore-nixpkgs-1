From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts: make into a scope
Date: Fri, 29 Dec 2023 15:50:43 +0000
Message-ID: <273158.c1872183306@nixpkgs.nixlore.dev>
In-Reply-To: <273158@nixpkgs.nixlore.dev>
References: <273158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273158#issuecomment-1872183306
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build mpvScripts

locally I get:

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nom-build nixpkgs/ -A mpvScripts --arg config '{ allowAliases = false; }'
Finished at 16:49:08 after 6s
/nix/store/lmaqxfk730kx02p4y9r704ifjw1my2lw-mpv-acompressor-0.36.0
/nix/store/p3ygh0ycd91ifrp7gaz0xajyqr3xgphn-mpv-autocrop-0.36.0
/nix/store/qzbfm6k81r22h4r4svzaw33cyi47p3gb-mpv-autodeint-0.36.0
/nix/store/8xxmg5hlssnbrh6ahdnvis6w7qqxy2mr-mpv-autoload-0.36.0
/nix/store/r01q82ii8qsyck1xr2nfw3gnskzhxv4f-blacklist-extensions-unstable-2023-12-18
/nix/store/7vkj26gk7nqbw9jgg895q4f09765b1p3-chapterskip-unstable-2022-09-08
/nix/store/yypkbjqd374cqyzs2i4dddb6mi3sgkyg-mpv-convert-script-2016-03-18
/nix/store/qrab2qfv9n6ns1c379a06vywwbpavwrk-video-cutter-unstable-2023-11-09
/nix/store/l9ahrhj2x58mvx5dg46j0f0a9wbr4ksj-mpv-inhibit-gnome-0.1.3
/nix/store/cvfhl05q9v3d4cdh892jjdmm03dpq9fx-mpv-mpris-1.1
/nix/store/vzqaq3zidng43l31p45bsi5npbfzx5pb-mpv-playlistmanager-unstable-2023-08-09
/nix/store/xkv2r0b4x0r865j47pqz3b2r7f8r20gz-mpv-webm-unstable-2023-11-18
/nix/store/nwvffw9fl550vdpm5fdpw1cbyd3nridy-mpvacious-0.25
/nix/store/lm6vl834n97p6cl4gmxcfc6s0jwpf922-mpv-quality-menu-4.1.1
/nix/store/nnc3ic7kv8h2abz2n7mp795r1m6fa4xs-seek-to-unstable-2023-12-18
/nix/store/1pv4g3qikxl4vj0rsknzydxaankk5akx-simple-mpv-ui-3.0.0
/nix/store/6kzfrrcn3pspa5lza3wyql8inwzhznr6-mpv_sponsorblock-unstable-2023-01-30
/nix/store/jl1ps2zh89sdqfx93j9m7c39gr5s3b5j-mpv_sponsorblock_minimal-unstable-2023-08-20
/nix/store/36s8llzpfmqb2ndaln18fb3xipsj5bh1-mpv-thumbfast-unstable-2023-12-08
/nix/store/r43k0ppxyily2cxiw59nwr1dd61w5dkz-mpv-thumbnail-script-0.5.3
/nix/store/mq5988fxxp9sijgnn7bv28nz9z7i52qw-uosc-5.1.1
/nix/store/mn2ccn16daizvdv9lybavxlz4skczpc8-visualizer-unstable-2023-08-13
/nix/store/1dnw5dhvm77kz7bm342pl1hmfk2cb0gk-vr-reversal-1.1
/nix/store/qzywwjz3pxs53kaqv0fd65jlb9zs6bm9-webtorrent-mpv-hook-1.4.1
```
