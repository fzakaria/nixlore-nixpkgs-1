From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity unusably slow (Wayland)
Date: Fri, 06 Dec 2024 00:31:01 +0000
Message-ID: <362248.c2521815325@nixpkgs.nixlore.dev>
In-Reply-To: <362248@nixpkgs.nixlore.dev>
References: <362248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362248#issuecomment-2521815325
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok have found you need to run with `--use-gl=egl` that why is working on my side.

Have retry 24.2.4 without egl is slow & with is fast same for 24.2.6
Normally when update is coming you have desktop file with this `Plasticity --use-gl=egl %U`
