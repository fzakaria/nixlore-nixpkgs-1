From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 17 Jun 2025 11:50:02 +0000
Message-ID: <401807.c2980069913@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2980069913
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming this has cooked sufficiently in unstable, anything preventing it from being backported to stable?
> 
> (I'm asking as 2.7 upstream doesn't list any breaking changes, but adds support for a new NVIDIA architecture and a few other features, which we might ship to stable users)

In theory yes, but usually we don't bother backporting such expensive updates.
I'm afraid a bunch of other python package updates would be required too to not bring additional regressions.

If you want to give it a shot, go for it!
