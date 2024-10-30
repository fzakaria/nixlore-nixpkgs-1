From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 12:36:15 +0000
Message-ID: <352304.c2446991947@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2446991947
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (ALVR/SteamVR continues broken on [undecimate](https://github.com/LuNeder/nixos-config/commit/6a78143a684622bc6de314bdbfd8d592662102f7#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) and on the [new K900 PR](https://github.com/LuNeder/nixos-config/commit/b4174da1e1bfc3d0eb73d672904fa7f65e3c71ef#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0) exactly the same way as on latest unstable)

Could you confirm that it works on the commit before https://github.com/NixOS/nixpkgs/pull/341219 and is broken after?

This should work: https://github.com/NixOS/nixpkgs/commit/273673e839189c26130d48993d849a84199523e6
This should break: https://github.com/NixOS/nixpkgs/commit/a3ccb7f562a93826ad0112adf20dc7f697b7713e
