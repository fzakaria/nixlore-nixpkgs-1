From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback wanted: Enable git by default
Date: Tue, 09 Jul 2024 21:48:06 +0000
Message-ID: <325924.c2218788532@nixpkgs.nixlore.dev>
In-Reply-To: <325924@nixpkgs.nixlore.dev>
References: <325924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325924#issuecomment-2218788532
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree, gitMinimal seems better a bit above 100M:
```
/nix/store/miy96yw5s98h469yj9ycq3wsad4v5imi-git-minimal-2.45.2	 116.9M
```

> Since NixOS seems to be trending towards a more flake-centric model, it makes sense to include this de-facto dependency by default.

As much as I hope it's getting the new standard/stable (maybe I missed something recently) I don't see a reason that will change soonTM compared to the previous years? Esp. now as there is nix and lix which could take different directions

I'm not per-se against it but I don't see the value in doing it now globally - maybe planning it for the next stable release?
