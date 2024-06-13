From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.1.1 -> 9.3.0
Date: Thu, 13 Jun 2024 07:44:10 +0000
Message-ID: <319042.c2164869617@nixpkgs.nixlore.dev>
In-Reply-To: <319042@nixpkgs.nixlore.dev>
References: <319042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319042#issuecomment-2164869617
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why. Besides that, I ran:
> 
> ```
> nix build --rebuild -Lf. --keep-going \
>   pgrok.pnpmDeps \
>   renovate.pnpmDeps \
>   youtube-music.pnpmDeps \
>   surrealist.ui.pnpmDeps
> ```
> 
> And they all succeeded, hence this version bump looks totally good to me.

I think it would be great if we had an easy way to test all FODs that rely on pnpm when updating. Maybe I can look into writing a test suite.
