From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Sat, 08 Feb 2025 16:30:19 +0000
Message-ID: <371737.c2645828152@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2645828152
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
┃ │     │           ┌─ ⚠ python3.12-pulsectl-asyncio-1.2.2 failed with exit code 1 after ⏱ 0s in pythonRuntimeDepsCheckHook
┃ │     │        ┌─ ⏸ python3.12-qtile-0.30.0
┃ │     │     ┌─ ⏸ system-path
┃ │     │  ┌─ ⏸ X-Restart-Triggers-polkit
┃ │     ├─ ⏸ unit-polkit.service
┃ │  ┌─ ⏸ system-units
┃ ├─ ⏸ etc
┃ ⏸ nixos-system-desktop-25.05.20250207.a3eaf5e
┣━━━ Builds            │ Downloads          │ Host                                                 
┃    ⏵ 4 │ ✔ 7 │       │     │      │       │ localhost                                            
┃        │     │       │     │ ↓ 29 │       │ https://cache.nixos.org                              
┗━ ∑ ⏵ 4 │ ✔ 7 │ ⏸ 134 │ ↓ 0 │ ↓ 29 │ ⏸ 203 │ ⚠ Exited after 1 build failures at 20:29:29 after 31s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```
