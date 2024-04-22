From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 12:37:51 +0000
Message-ID: <304943.c2069290500@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2069290500
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading Mods through Steam Workshop and using SteamCMD makes this happen:
![image](https://github.com/NixOS/nixpkgs/assets/97130632/3a4f0505-4c4e-4fd4-a29d-776be68def01)
```
Traceback (most recent call last):
  File "/nix/store/1z4866d120y75r7ndlb7mvvj9s2gjh2p-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/views/main_content_panel.py", line 1952, in _do_download_mods_with_steamcmd
    self.steamcmd_wrapper.download_mods(
  File "/nix/store/1z4866d120y75r7ndlb7mvvj9s2gjh2p-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/utils/steam/steamcmd/wrapper.py", line 118, in download_mods
    runner.execute(
  File "/nix/store/1z4866d120y75r7ndlb7mvvj9s2gjh2p-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/windows/runner_panel.py", line 218, in execute
    self.process.setProgram(command)
TypeError: 'PySide6.QtCore.QProcess.setProgram' called with wrong argument types:
  PySide6.QtCore.QProcess.setProgram(PosixPath)
Supported signatures:
  PySide6.QtCore.QProcess.setProgram(str)
```
Logs:
[RimSort.log](https://github.com/NixOS/nixpkgs/files/15062979/RimSort.log)
