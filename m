From: "tgulacsi" <tgulacsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: build against sdl3
Date: Fri, 05 Dec 2025 07:09:59 +0000
Message-ID: <393673.c3615578028@nixpkgs.nixlore.dev>
In-Reply-To: <393673@nixpkgs.nixlore.dev>
References: <393673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393673#issuecomment-3615578028
X-GitHub-Login: tgulacsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only found this now, sorry - I have the same PR: #467919 which I'm closing now.

So, I'm reporting that this works flawlessly with FreeRDP v3.18.0, SDL v3.2.26.

~~~
[07:12:58:658] [265832:00040e68] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_SYSTEM] App name: sdl-freerdp
[07:12:58:658] [265832:00040e68] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_SYSTEM] App version: 3.18.0 (n/a)
[07:12:58:658] [265832:00040e68] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_SYSTEM] App ID: com.freerdp.client.sdl3
[07:12:58:658] [265832:00040e68] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_SYSTEM] SDL revision: SDL-3.2.26-GIT-NOTFOUND
~~~
