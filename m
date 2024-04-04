From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.380 -> 0.381
Date: Thu, 04 Apr 2024 13:25:25 +0000
Message-ID: <301540.r1979901288@nixpkgs.nixlore.dev>
In-Reply-To: <301540@nixpkgs.nixlore.dev>
References: <301540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301540#pullrequestreview-1979901288
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built artifacts LGTM:

```txt
╰─λ find (nix build -L nixpkgs#hwdata --no-link --print-out-paths) -type f | sort
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/lib/modprobe.d/dist-blacklist.conf
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/hwdata/iab.txt
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/hwdata/oui.txt
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/hwdata/pci.ids
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/hwdata/pnp.ids
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/hwdata/usb.ids
/nix/store/cnij8srdhyk1q5al6g4gaaf4l9fv9dhr-hwdata-0.380/share/pkgconfig/hwdata.pc

╰─λ find (nix build -L .#hwdata --no-link --print-out-paths) -type f | sort
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/lib/modprobe.d/dist-blacklist.conf
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/hwdata/iab.txt
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/hwdata/oui.txt
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/hwdata/pci.ids
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/hwdata/pnp.ids
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/hwdata/usb.ids
/nix/store/spc01yc7mynw5wcsmjkphz3a47hn455b-hwdata-0.381/share/pkgconfig/hwdata.pc
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
