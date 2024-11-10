From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Sun, 10 Nov 2024 21:12:14 +0000
Message-ID: <313208.c2466919588@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-2466919588
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe AdoptOpenJDK is already gone

Yes, that appears to be the case. We have [`adoptopenjdk-icedtea-web`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix), which I'm not sure about.

> I don’t personally see the point of Corretto since AFAICT it’s just a vanilla OpenJDK build like ours and Temurin but apparently @\\rollf does :)

I agree, though I'm curious about Rolf's opinion (I'm not familiar with Corretto).
