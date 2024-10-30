From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 15:14:18 +0000
Message-ID: <352304.c2447490834@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2447490834
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> figure out which commits exist between [273673e](https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6)’s parent and [fb4afaa](https://github.com/NixOS/nixpkgs/commit/fb4afaa052082fe0d9f5a325047deb429e782bdf)’s parent so we could try those and know exactly which commit broke ALVR. If there's a way of listing that on GitHub or something,

Apparently this might do the job: https://github.com/NixOS/nixpkgs/compare/fb4afaa052082fe0d9f5a325047deb429e782bdf...273673e839189c26130d48993d849a84199523e6
Now there are around 800 commits in there to check, 

I got some college stuff to do rn, but later today or friday I'll take a closer look at those and try some of them out
