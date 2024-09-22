From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:37:25 +0000
Message-ID: <308097.c2366910515@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366910515
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wha... so I went and ran `alvr_dashboard --debug` to see if I get anything from there and this is what the terminal's showing
```
❯ alvr_dashboard --debug
find: ‘/proc/5431/fd/0’: Permission denied
find: ‘/proc/5431/fd/1’: Permission denied
find: ‘/proc/5431/fd/2’: Permission denied
find: ‘/proc/5431/fd/3’: Permission denied
find: ‘/proc/5431/fd/4’: Permission denied
find: ‘/proc/5431/fd/5’: Permission denied
find: ‘/proc/5431/fd/6’: Permission denied
find: ‘/proc/5431/fd/7’: Permission denied
find: ‘/proc/5431/fd/8’: Permission denied
find: ‘/proc/5431/fd/9’: Permission denied
find: ‘/proc/5431/fd/10’: Permission denied
find: ‘/proc/5431/fd/11’: Permission denied
find: ‘/proc/5431/fd/12’: Permission denied
find: ‘/proc/5431/fd/13’: Permission denied
find: ‘/proc/5431/fd/14’: Permission denied
find: ‘/proc/5431/fd/15’: Permission denied
find: ‘/proc/5431/fd/16’: Permission denied
find: ‘/proc/5431/fd/17’: Permission denied
find: ‘/proc/5431/fd/18’: Permission denied
find: ‘/proc/5431/fd/19’: Permission denied
find: ‘/proc/5431/fd/20’: Permission denied
find: ‘/proc/5431/fd/21’: Permission denied
find: ‘/proc/5431/fd/22’: Permission denied
find: ‘/proc/5431/fd/23’: Permission denied
find: ‘/proc/5431/fd/24’: Permission denied
find: ‘/proc/5431/fd/25’: Permission denied
find: ‘/proc/5431/fd/26’: Permission denied
find: ‘/proc/5431/fd/27’: Permission denied
find: ‘/proc/5431/fd/28’: Permission denied
find: ‘/proc/5431/fd/29’: Permission denied
find: ‘/proc/5431/fd/30’: Permission denied
find: ‘/proc/5431/fd/31’: Permission denied
find: ‘/proc/5431/fd/32’: Permission denied
find: ‘/proc/5431/fd/33’: Permission denied
find: ‘/proc/5431/fd/34’: Permission denied
find: ‘/proc/5431/fd/35’: Permission denied
find: ‘/proc/5431/fd/36’: Permission denied
find: ‘/proc/5431/fd/37’: Permission denied
find: ‘/proc/5431/fd/38’: Permission denied
find: ‘/proc/5431/fd/39’: Permission denied
find: ‘/proc/5431/fd/40’: Permission denied
find: ‘/proc/5431/fd/41’: Permission denied
find: ‘/proc/5431/fd/42’: Permission denied
find: ‘/proc/5431/fd/43’: Permission denied
find: ‘/proc/5431/fd/44’: Permission denied
find: ‘/proc/5431/fd/45’: Permission denied
find: ‘/proc/5431/fd/46’: Permission denied
find: ‘/proc/5431/fd/47’: Permission denied
find: ‘/proc/5431/fd/48’: Permission denied
find: ‘/proc/5431/fd/49’: Permission denied
find: ‘/proc/5431/fd/50’: Permission denied
find: ‘/proc/5431/fd/51’: Permission denied
find: ‘/proc/5431/fd/52’: Permission denied
find: ‘/proc/5431/fd/53’: Permission denied
find: ‘/proc/5431/fd/54’: Permission denied
find: ‘/proc/5431/fd/55’: Permission denied
find: ‘/proc/5431/fd/56’: Permission denied
find: ‘/proc/5431/fd/57’: Permission denied
find: ‘/proc/5431/fd/58’: Permission denied
find: ‘/proc/5431/fd/59’: Permission denied
find: ‘/proc/5431/fd/60’: Permission denied
find: ‘/proc/5431/fd/61’: Permission denied
find: ‘/proc/5431/fd/62’: Permission denied
find: ‘/proc/5431/fd/63’: Permission denied
find: ‘/proc/5431/fd/64’: Permission denied
find: ‘/proc/5431/fd/65’: Permission denied
find: ‘/proc/5431/fd/66’: Permission denied
find: ‘/proc/5431/fd/67’: Permission denied
find: ‘/proc/5431/fd/68’: Permission denied
find: ‘/proc/5431/fd/69’: Permission denied
find: ‘/proc/5431/fd/70’: Permission denied
find: ‘/proc/5431/fd/71’: Permission denied
find: ‘/proc/5431/fd/72’: Permission denied
find: ‘/proc/5431/fd/73’: Permission denied
find: ‘/proc/5431/fd/74’: Permission denied
find: ‘/proc/5431/fd/75’: Permission denied
find: ‘/proc/5431/fd/76’: Permission denied
find: ‘/proc/5431/fd/77’: Permission denied
find: ‘/proc/5431/fd/78’: Permission denied
find: ‘/proc/5431/fd/79’: Permission denied
find: ‘/proc/5431/fd/80’: Permission denied
find: ‘/proc/5431/fd/81’: Permission denied
find: ‘/proc/5431/fd/82’: Permission denied
find: ‘/proc/5431/fd/83’: Permission denied
find: ‘/proc/5431/fd/84’: Permission denied
find: ‘/proc/5431/fd/85’: Permission denied
find: ‘/proc/5431/fd/86’: Permission denied
find: ‘/proc/5431/fd/87’: Permission denied
find: ‘/proc/5431/fd/89’: Permission denied
find: ‘/proc/5431/fd/90’: Permission denied
find: ‘/proc/5431/fd/91’: Permission denied
find: ‘/proc/5431/fd/92’: Permission denied
find: ‘/proc/5431/fd/93’: Permission denied
find: ‘/proc/5431/fd/94’: Permission denied
find: ‘/proc/5431/fd/95’: Permission denied
find: ‘/proc/5431/fd/96’: Permission denied
find: ‘/proc/5431/fd/97’: Permission denied
find: ‘/proc/5431/fd/98’: Permission denied
find: ‘/proc/5431/fd/99’: Permission denied
find: ‘/proc/5431/fd/100’: Permission denied
find: ‘/proc/5431/fd/101’: Permission denied
find: ‘/proc/5431/fd/102’: Permission denied
find: ‘/proc/5431/fd/103’: Permission denied
find: ‘/proc/5431/fd/104’: Permission denied
find: ‘/proc/5431/fd/105’: Permission denied
find: ‘/proc/5431/fd/106’: Permission denied
find: ‘/proc/5431/fd/107’: Permission denied
find: ‘/proc/5431/fd/108’: Permission denied
find: ‘/proc/5431/fd/109’: Permission denied
find: ‘/proc/5431/fd/110’: Permission denied
find: ‘/proc/5431/fd/111’: Permission denied
find: ‘/proc/5431/fd/112’: Permission denied
find: ‘/proc/5431/fd/113’: Permission denied
find: ‘/proc/5431/fd/114’: Permission denied
find: ‘/proc/5431/fd/115’: Permission denied
find: ‘/proc/5431/fd/116’: Permission denied
find: ‘/proc/5431/fd/117’: Permission denied
find: ‘/proc/5431/fd/118’: Permission denied
find: ‘/proc/5431/fd/119’: Permission denied
find: ‘/proc/5431/fd/120’: Permission denied
find: ‘/proc/5431/fd/121’: Permission denied
find: ‘/proc/5431/fd/122’: Permission denied
find: ‘/proc/5431/fd/123’: Permission denied
find: ‘/proc/5431/fd/124’: Permission denied
find: ‘/proc/5431/fd/125’: Permission denied
find: ‘/proc/5431/fd/126’: Permission denied
find: ‘/proc/5431/fd/127’: Permission denied
find: ‘/proc/5431/fd/128’: Permission denied
find: ‘/proc/5431/fd/130’: Permission denied
find: ‘/proc/5431/fd/134’: Permission denied
find: ‘/proc/5431/fd/135’: Permission denied
find: ‘/proc/5431/fd/136’: Permission denied
find: ‘/proc/5431/fd/137’: Permission denied
find: ‘/proc/5431/fd/138’: Permission denied
find: ‘/proc/5431/fd/139’: Permission denied
find: ‘/proc/5431/fd/140’: Permission denied
find: ‘/proc/5431/fd/141’: Permission denied
find: ‘/proc/5431/fd/142’: Permission denied
find: ‘/proc/5431/fd/144’: Permission denied
find: ‘/proc/5431/fd/145’: Permission denied
find: ‘/proc/5431/fd/146’: Permission denied
find: ‘/proc/5431/fd/147’: Permission denied
find: ‘/proc/5431/fd/148’: Permission denied
find: ‘/proc/5431/fd/149’: Permission denied
find: ‘/proc/5431/fd/151’: Permission denied
find: ‘/proc/5431/fd/155’: Permission denied
steam.sh[56767]: Running Steam on nixos 24.11 64-bit
steam.sh[56767]: STEAM_RUNTIME is enabled automatically
setup.sh[56856]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[56895]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[56895]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[56767]: Steam client's requirements are satisfied
Steam is already running, exiting (command line was forwarded).
[13:34:56.452 INFO alvr_dashboard::data_sources] Server connected

```
