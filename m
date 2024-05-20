From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Mon, 20 May 2024 14:05:14 +0000
Message-ID: <310138.c2120532841@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#issuecomment-2120532841
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I keep getting
> 
> ```
> Error opening /nix/store/jdcag779xa9a6ashdbg1lh88hmsv620a-ultraleap-hand-tracking-control-panel-3.4.1/opt/ultraleap-hand-tracking-control-panel/unity.lock: Read-only file system
> ```
> 
> this might need an fhs?

From what I could tell, this didn't affect the application. I think this is just an optional locking mechanism from Unity. We can just ignore that error.
