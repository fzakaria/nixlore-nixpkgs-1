From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Sat, 05 Jul 2025 01:22:26 +0000
Message-ID: <422561.c3037599048@nixpkgs.nixlore.dev>
In-Reply-To: <422561@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#issuecomment-3037599048
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422561`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16082915485

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mullvad-vpn

  :white_check_mark: 1 package built:

- mullvad

---

Error logs: `x86_64-linux`

mullvad-vpn
<pre>    libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/73l80gfxnnchah2dzd97w42dc71dv4vx-systemd-257.6/lib:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/4s589gkf8z49rwd146l9n4604q4fgpad-libnotify-0.8.6/lib:/nix/store/sa2cnfk2yf2rcvndph266q40zx5wbfgw-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-problem-report
searching for dependencies of /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-problem-report
    libdbus-1.so.3 -> found: /nix/store/w27nphjqdlrwdff4y77nwjyvii68iq5j-dbus-1.14.10-lib/lib
    libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/73l80gfxnnchah2dzd97w42dc71dv4vx-systemd-257.6/lib:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/4s589gkf8z49rwd146l9n4604q4fgpad-libnotify-0.8.6/lib:/nix/store/sa2cnfk2yf2rcvndph266q40zx5wbfgw-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/h64w118vqfw706px8ranz6cx07ki06jl-wayland-1.23.1/lib:/nix/store/w27nphjqdlrwdff4y77nwjyvii68iq5j-dbus-1.14.10-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/bin/.mullvad-vpn-wrapped to be relative to /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7
rewriting symlink /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/bin/.mullvad-gui-wrapped to be relative to /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7
rewriting symlink /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/bin/mullvad-problem-report to be relative to /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 2025.7 in the output of the command /nix/store/8rc93l38rcljzj6wklalrd9w1rdn57y6-mullvad-vpn-2025.7/bin/mullvad-vpn --version
[239:0705/005615.023822:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mullvad-vpn

  :white_check_mark: 1 package built:

- mullvad

---

Error logs: `aarch64-linux`

mullvad-vpn
<pre>searching for dependencies of /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/share/mullvad/resources/openvpn
setting RPATH to: /nix/store/34mbfck7lkqkfpi826fmw56iyr16qyml-systemd-257.6/lib:/nix/store/l53yn2f78z01z4d2p7vp021lsg25vsgs-libglvnd-1.7.0/lib:/nix/store/f6v7d7k0j8dvgj4n4dr8j2zfi94hby3k-libnotify-0.8.6/lib:/nix/store/b7x2i0air4sjdcxqgy30gl774nj4rqc3-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/f7gkj7w3yryys36dldvixff26sy44y69-wayland-1.23.1/lib
searching for dependencies of /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/share/mullvad/resources/libtalpid_openvpn_plugin.so
    libgcc_s.so.1 -> found: /nix/store/2fhvd77qrid2svidz4fwki73n96320ys-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/2fhvd77qrid2svidz4fwki73n96320ys-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-problem-report
searching for dependencies of /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-problem-report
    libdbus-1.so.3 -> found: /nix/store/6m1qzh5qwzcksiyacsslz8g23pv610va-dbus-1.14.10-lib/lib
    libgcc_s.so.1 -> found: /nix/store/2fhvd77qrid2svidz4fwki73n96320ys-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/34mbfck7lkqkfpi826fmw56iyr16qyml-systemd-257.6/lib:/nix/store/l53yn2f78z01z4d2p7vp021lsg25vsgs-libglvnd-1.7.0/lib:/nix/store/f6v7d7k0j8dvgj4n4dr8j2zfi94hby3k-libnotify-0.8.6/lib:/nix/store/b7x2i0air4sjdcxqgy30gl774nj4rqc3-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/f7gkj7w3yryys36dldvixff26sy44y69-wayland-1.23.1/lib:/nix/store/6m1qzh5qwzcksiyacsslz8g23pv610va-dbus-1.14.10-lib/lib:/nix/store/2fhvd77qrid2svidz4fwki73n96320ys-gcc-14.3.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/bin/.mullvad-gui-wrapped to be relative to /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7
rewriting symlink /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/bin/.mullvad-vpn-wrapped to be relative to /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7
rewriting symlink /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/bin/mullvad-problem-report to be relative to /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 2025.7 in the output of the command /nix/store/jkgwwl58i7wpyw7h1w55iibw1xbs33l1-mullvad-vpn-2025.7/bin/mullvad-vpn --version
[239:0705/005637.834593:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[247:0705/005637.854348:ERROR:content_main_runner_impl.cc(473)] Failed to initialize cpuinfo</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mullvad

---

Error logs: `x86_64-darwin`

mullvad
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 5 minutes 2 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.FPaPJBcgva
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.FPaPJBcgva
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.FPaPJBcgva
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-mullvad-2025.7.drv-0/ in /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7...
patching script interpreter paths in /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7
stripping (with command strip and flags -S) in  /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7/lib /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7/share/mullvad/libtalpid_openvpn_plugin.so points to a missing target: /nix/store/rifkxpg1gxx7abc3i9mmg3lp8rajhgy8-mullvad-2025.7/lib/libtalpid_openvpn_plugin.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mullvad

---

Error logs: `aarch64-darwin`

mullvad
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 2 minutes 20 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.eLdtZQ3FJ2
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.eLdtZQ3FJ2
Generating shell completions to /private/tmp/nix-build-mullvad-2025.7.drv-0/tmp.eLdtZQ3FJ2
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-mullvad-2025.7.drv-0/ in /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7...
patching script interpreter paths in /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7
stripping (with command strip and flags -S) in  /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/lib /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/share/mullvad/libtalpid_openvpn_plugin.so points to a missing target: /nix/store/vk1pz26dh4qv5fmz76xi59wzfs6b9cdl-mullvad-2025.7/lib/libtalpid_openvpn_plugin.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
