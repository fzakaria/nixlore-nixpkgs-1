From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetDeps: unescape url encoded paths
Date: Sun, 10 Nov 2024 22:23:10 +0000
Message-ID: <337096.c2466959983@nixpkgs.nixlore.dev>
In-Reply-To: <337096@nixpkgs.nixlore.dev>
References: <337096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337096#issuecomment-2466959983
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this same issue packaging `qbittorrent-cli` which uses a URL-encoded download of the `System.ValueTuple` library. I worked around it for now by bumping the dotnet version manually like you did in https://github.com/NixOS/nixpkgs/pull/336611.
