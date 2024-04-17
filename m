From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: Adding sparse protocol
Date: Wed, 17 Apr 2024 07:22:01 +0000
Message-ID: <304583.c2060556039@nixpkgs.nixlore.dev>
In-Reply-To: <304583@nixpkgs.nixlore.dev>
References: <304583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304583#issuecomment-2060556039
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed commit to follow the conventions.
I'll try to review how tests are done and add a new one or modify the basic one today or tomorrow. It's not a big difference, just Cargo.lock with sparse+https:// instead of registry+https:// but I'll review it first and post if any doubt.

> Overall, this looks good, thank you so much! I haven't been keeping up with the progress of the sparse registry -- I had thought that **it wouldn't actually change the lock file**, but looks like I'm wrong there.
> 

That's true for crates.io, but if you want to use a self hosted alternative like kellnr isn't working with this. You have to define the registry as sparse+https://... and every dependency on Cargo.lock will be the same.
