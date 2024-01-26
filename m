From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Fri, 26 Jan 2024 11:05:35 +0000
Message-ID: <277220.c1911896380@nixpkgs.nixlore.dev>
In-Reply-To: <277220@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#issuecomment-1911896380
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest force push was simply to ensure exact permissions lineup with whats current.
previous was non problematic but also uselessly open for the group with `750`, corrected to `700`
( there must be a better way to comment on this stuff with the github ui)
