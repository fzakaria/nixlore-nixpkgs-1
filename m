From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 16 Sep 2024 00:07:05 +0000
Message-ID: <308097.c2351845075@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2351845075
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That looks like an error to do with AV1 try using h264 or HEVC.
> 
> Not using AV1 (alvr doesn't support it on nvidia), that happens both on HEVC and h264

It looks like its using the incorrect device then, its using an AMD Driver; maybe your integrated graphics?
