From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Tue, 21 Jan 2025 21:36:06 +0000
Message-ID: <351516.c2605788053@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2605788053
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this issue too, and it's going to be increasingly important for gamescope to work as HDR starts working on Linux as this is the only currently supported method for Proton to give HDR information to the compositor; is there really nothing we can do to allow CAP_SYS_NICE for gamescope sessions nested in steam? 

Would it be possible to give the whole Steam FHSEnv CAP_SYS_NICE so that programs spawned below that have CAP_SYS_NICE too? That might solve the problem, as long as you are willing to trust steam and everything below it to have that capability.
