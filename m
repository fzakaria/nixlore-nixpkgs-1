From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:56:17 +0000
Message-ID: <308097.c2366916953@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366916953
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wha... so I went and ran `alvr_dashboard --debug` to see if I get anything from there and this is what the terminal's showing
> 
> ```
> ❯ alvr_dashboard --debug
> find: ‘/proc/5431/fd/0’: Permission denied
> [...]
> find: ‘/proc/5431/fd/151’: Permission denied
> find: ‘/proc/5431/fd/155’: Permission denied
> steam.sh[56767]: Running Steam on nixos 24.11 64-bit
> steam.sh[56767]: STEAM_RUNTIME is enabled automatically
> setup.sh[56856]: Steam runtime environment up-to-date!
> steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
> run.sh[56895]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
> run.sh[56895]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
> steam.sh[56767]: Steam client's requirements are satisfied
> Steam is already running, exiting (command line was forwarded).
> [13:34:56.452 INFO alvr_dashboard::data_sources] Server connected
> ```

I also see those here, but they seem to have no negative effects since alvr works

You can probably ignore those.

> Also what options do you currently have enabled in ALVR? Posting my ALVR session file to show what I have enabled
> [session.json](https://github.com/user-attachments/files/17090747/session.json)

Here's mine:  [session.json](https://github.com/user-attachments/files/17090876/session.json)
