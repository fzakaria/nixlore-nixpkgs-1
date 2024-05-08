From: "EsAu79p" <EsAu79p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aw-watcher-window-wayland: fix version of rustc-serialize
Date: Wed, 08 May 2024 17:37:17 +0000
Message-ID: <310125.r2046269979@nixpkgs.nixlore.dev>
In-Reply-To: <310125@nixpkgs.nixlore.dev>
References: <310125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310125#pullrequestreview-2046269979
X-GitHub-Login: EsAu79p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me since it fixes the build issue. 

I no longer use this software since it stopped supporting hyprland. 
I attempted to test functionality using sway, but it is also dropped. I then quickly attempted to set it up on KDE and Phosh but did not get anything to work. 
The project itself has not seen any activity for 7 months and also suggests people to use a different project ActivityWatch/aw-watcher-window-wayland#34.  

The program did build and launch but since neither hyprland nor sway expose the idle object that it needs it exits, but that behavior is not related to this PR. 
```
thread 'main' panicked at src/idle.rs:79:10:
Wayland session does not expose a Idle object, this window manager is most likely not supported: Missing
```

Results of nixpkgs-review is 
1 package built:
aw-watcher-window-wayland

Reviewed-by: EsAu79p <EsAu79p@users.noreply.github.com>
