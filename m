From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.5.4
Date: Thu, 17 Jul 2025 18:25:13 +0000
Message-ID: <419685.c3085025802@nixpkgs.nixlore.dev>
In-Reply-To: <419685@nixpkgs.nixlore.dev>
References: <419685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419685#issuecomment-3085025802
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a warning but I get this real error : 
```
[755/760] Building Go component nd-mcp
FAILED: nd-mcp /build/source/build/nd-mcp
cd /build/source/src/web/mcp/bridges/stdio-golang && /nix/store/hvn9cprr3p61gjlahk9pq4bmp3zaxj4a-cmake-3.31.7/bin/cmake -E env GOROOT=/nix/store/xrzqlk92h7z5mz9mlc4a9dyy91n5b68i-go-1.24.4/share/go CGO_ENABLED=0 GOPROXY=file:///ni>
go: downloading nhooyr.io/websocket v1.8.17
nd-mcp.go:20:2: unrecognized import path "nhooyr.io/websocket": https fetch: Get "https://nhooyr.io/websocket?go-get=1": dial tcp: lookup nhooyr.io on [::1]:53: read udp [::1]:55060->[::1]:53: read: connection refused
[756/760] Linking CXX executable systemd-units.plugin
```
