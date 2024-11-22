From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: upower-1.90.4 (from master branch after staging was merged #348827)
Date: Fri, 22 Nov 2024 07:52:06 +0000
Message-ID: <352556.c2493093635@nixpkgs.nixlore.dev>
In-Reply-To: <352556@nixpkgs.nixlore.dev>
References: <352556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352556#issuecomment-2493093635
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When upgrading to `release-24.11`:

```
building the system configuration...
error: builder for '/nix/store/wl1i9lzdnam4apma76rflgj4ivmaxb76-power-profiles-daemon-0.23.drv' failed with exit code 3;
       last 10 log lines:
       > 110/115 Tests.test_amd_pstate_upower                                                      FAIL            8.31s   exit status 1
       >
       > Ok:                 112
       > Expected Fail:      0
       > Fail:               3
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/wl1i9lzdnam4apma76rflgj4ivmaxb76-power-profiles-daemon-0.23.drv'.
error: 1 dependencies of derivation '/nix/store/79x94fg729pd5x38m2kkrlsqj36n1hkl-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mvx663bbr6849xzwv32r2q4bkgc6hqfk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/apv5ihvljphxzf5d1jp9njpb1szfy7hx-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zqdirqpjbqdb463przg3yplb5lgf2fyj-nixos-system-brenton-go-24.11.20241121.aa2d10c.drv' failed to build
nixos-rebuild failed with exit status 1.
```

Ran the same `nixos-rebuild switch` command again, and looks like it's working…
