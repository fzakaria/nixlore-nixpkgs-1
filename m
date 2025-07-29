From: "kKdH" <kKdH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.1.17-1r17318 -> 7.1.46-1r4685
Date: Tue, 29 Jul 2025 12:02:24 +0000
Message-ID: <379388.c3132159427@nixpkgs.nixlore.dev>
In-Reply-To: <379388@nixpkgs.nixlore.dev>
References: <379388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379388#issuecomment-3132159427
X-GitHub-Login: kKdH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is successful:

```
┏━ Dependency Graph:
┃    ┌─ ✔ user-environment ⏱ 1s
┃    │                    ┌─ ✔ picoscope_7.1.46-1r4685_amd64.deb ⏱ 7s
┃    │                    ├─ ✔ liblibps5000-2.1.148-3r6156 ⏱ 1s
┃    │                    │  ┌─ ✔ libps4000a_2.2.176-2r7647_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ liblibps4000a-2.2.176-2r7647 ⏱ 1s
┃    │                    ├─ ✔ liblibps4000-2.1.148-2r6156 ⏱ 1s
┃    │                    │  ┌─ ✔ libps3000a_2.1.147-6r7513_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ liblibps3000a-2.1.147-6r7513 ⏱ 2s
┃    │                    ├─ ✔ liblibps3000-4.0.146-3r6147 ⏱ 2s
┃    │                    ├─ ✔ liblibps2000a-2.2.150-5r6523 ⏱ 2s
┃    │                    ├─ ✔ liblibps2000-3.0.146-3r6147 ⏱ 2s
┃    │                    │  ┌─ ✔ libpicocv_1.1.40-beta2r340_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ liblibpicocv-1.1.40-beta2r340 ⏱ 2s
┃    │                    │  ┌─ ✔ libps6000a_2.0.148-0r93_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ liblibps6000a-2.0.148-0r93 ⏱ 1s
┃    │                    ├─ ✔ liblibps6000-2.1.148-6r6156 ⏱ 1s
┃    │                    │  ┌─ ✔ libps5000a_2.2.4-5r5042_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ liblibps5000a-2.2.4-5r5042 ⏱ 1s
┃    │                    │  ┌─ ✔ libpicoipp_1.4.0-4r161_amd64.deb ⏱ 1s
┃    │                    ├─ ✔ libpicoipp-1.4.0-4r161 ⏱ 5s
┃    │                 ┌─ ✔ picoscope-7.1.46-1r4685 ⏱ 4s
┃    │              ┌─ ✔ home-manager-path ⏱ 1s
┃    │           ┌─ ✔ hm_fontconfigconf.d10hmfonts.conf 
┃    │        ┌─ ✔ home-manager-files ⏱ 1s
┃    │     ┌─ ✔ home-manager-generation 
┃    │  ┌─ ✔ unit-home-manager-elmar.service 
┃    ├─ ✔ system-units ⏱ 2s
┃ ┌─ ✔ etc ⏱ 1s
┃ ✔ nixos-system-c415lx084833926-25.11.20250728.dc96378 ⏱ 1s
┣━━━ Builds           │ Downloads         │ Host                            
┃        │ ✔ 29 │     │     │       │     │ localhost                       
┃        │      │     │     │ ↓ 273 │     │ https://cache.nixos.org         
┗━ ∑ ⏵ 0 │ ✔ 29 │ ⏸ 0 │ ↓ 0 │ ↓ 273 │ ⏸ 0 │ Finished at 13:59:10 after 1m52s
```

But launching Picoscope fails:

```
❯ picoscope                                 
Cannot open assembly '/nix/store/pnpn0fm1sriafvyz3xna5lx6k10as079-picoscope-7.1.46-1r4685/lib/PicoScope.GTK.exe': No such file or directory.
```
