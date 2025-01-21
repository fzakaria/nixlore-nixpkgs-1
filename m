From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: drop findutils locate support
Date: Tue, 21 Jan 2025 17:18:04 +0000
Message-ID: <375544.c2605318905@nixpkgs.nixlore.dev>
In-Reply-To: <375544@nixpkgs.nixlore.dev>
References: <375544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375544#issuecomment-2605318905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest switching to `plocate` as the default package, if there arent any specific reasons to prefer 'mlocate'.
> It seems close to `mlocate` feature wise, but appears to be the fastest implementation and the one generally recommended nowadays.

I briefly thought about this too and since I couldn't come up with a reason against it, we are going with that 🎉
