From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: use fewer vendored libraries
Date: Fri, 09 Feb 2024 07:47:44 +0000
Message-ID: <287295.c1935469445@nixpkgs.nixlore.dev>
In-Reply-To: <287295@nixpkgs.nixlore.dev>
References: <287295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287295#issuecomment-1935469445
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VBox tests look good:

```
/nix/store/1i0i506liyh6p96skwcj9mxl8rrmw8fx-vm-test-run-virtualbox-headless
/nix/store/jm4lcy7m1v9g3d4c0ivlf324g4gz9as1-vm-test-run-virtualbox-host-usb-permissions
/nix/store/2f4aa4fz5awrklpa7c1c6zjj3wjknp0p-vm-test-run-virtualbox-net-hostonlyif
/nix/store/hsr3ml7ql78n2dbxasy7f7adzn9vz0y0-vm-test-run-virtualbox-simple-cli
/nix/store/ra1v2nh0cq87pnv3w7nw1gmx34whxmw0-vm-test-run-virtualbox-simple-gui
/nix/store/dsg3ypb29qqldxq0bcxk3qyvaczpzwj4-vm-test-run-virtualbox-systemd-detect-virt
```
