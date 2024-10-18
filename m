From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Fri, 18 Oct 2024 20:31:50 +0000
Message-ID: <348821.c2423189858@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#issuecomment-2423189858
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As previously mentioned, after #348821 we only need to provide a stable msedgedriver (and therefore we can also keep the derivation in by-name).
> 
> What about making it work with different architectures? Again feel free to ask for help when you get stuck, and a reference for that is in [dbeaver-bin](https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/db/dbeaver-bin/package.nix#L22-L42).

I think I have a first attempt, stupid question, but how do i get the hashes / test if it works if i do not have a mac on hand?
