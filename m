From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: populate cmakeFlags but dontUseCmakeConfigure
Date: Tue, 19 Mar 2024 09:05:20 +0000
Message-ID: <296551.c2006408922@nixpkgs.nixlore.dev>
In-Reply-To: <296551@nixpkgs.nixlore.dev>
References: <296551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296551#issuecomment-2006408922
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do people think of dontUseCmakeConfigure = "partial" or something similar?

I'd just separate https://github.com/NixOS/nixpkgs/blob/fccb6b42c3cad4e664236de94b0f9a0ea22b1d6e/pkgs/by-name/cm/cmake/setup-hook.sh#L38-L122 into a function and call it from `cmakeConfigurePhase`
