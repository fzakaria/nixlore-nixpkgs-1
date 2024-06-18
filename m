From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara: 1.7.0-stable3 -> 1.10.0-stable1
Date: Tue, 18 Jun 2024 03:44:05 +0000
Message-ID: <285110.c2174928377@nixpkgs.nixlore.dev>
In-Reply-To: <285110@nixpkgs.nixlore.dev>
References: <285110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285110#issuecomment-2174928377
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on darwin:

```
/tmp/nix-build-sayonara-1.10.0-stable1.drv-0/source/src/Components/Playlist/PlaylistModifiers.cpp:182:21: error: no matching function for call to 'max'
                                return timeMs + std::max(0L, track.durationMs());
```
