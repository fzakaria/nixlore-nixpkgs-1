From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Thu, 22 May 2025 16:47:50 +0000
Message-ID: <368598.c2901913067@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2901913067
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> openjdk 24-beta 2025-03-18
> OpenJDK Runtime Environment Temurin-24+9-202408011942 (build 24-beta+9-ea)
> OpenJDK 64-Bit Server VM Temurin-24+9-202408011942 (build 24-beta+9-ea, mixed mode, sharing)
> ```
> 
> (pretty surprising to see 2025-03-18 in there - but that doesn't seem to have anything to do with this particular PR :) )

I just noticed that 25-ea+23 has `openjdk version "25-ea" 2025-09-16`.  So they seem to be using the target release date of the GA release. Pretty cool that JDK releases are happening like "clockwork"!  (Or maybe "calendar-work" given the timeframes)
