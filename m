From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textual: disable failing test
Date: Mon, 17 Feb 2025 07:58:58 +0000
Message-ID: <382679.c2662321379@nixpkgs.nixlore.dev>
In-Reply-To: <382679@nixpkgs.nixlore.dev>
References: <382679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382679#issuecomment-2662321379
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it's fixed by https://github.com/NixOS/nixpkgs/pull/382008, please try building textual on master. If you can reproduce the failure, please share the logs.
https://nixpk.gs/pr-tracker.html?pr=382008
Edit: this only fixes the `test_focus_...` failures, I'll look into `test_async_reactive_watch_callbacks_go_on_the_watcher` as soon as I have time.
It's also currently green on hydra, so it should work for you on the nixos-unstable release.

![Screenshot_20250217-092120_Firefox Beta.png](https://github.com/user-attachments/assets/322e9454-97ec-44f6-b5a2-6f9e509a8ecb)
