From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-mirror: 0.14.2 -> 0.15.0
Date: Sat, 30 Dec 2023 12:40:34 +0000
Message-ID: <277710.r1799554851@nixpkgs.nixlore.dev>
In-Reply-To: <277710@nixpkgs.nixlore.dev>
References: <277710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277710#pullrequestreview-1799554851
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please update this?
```patch
- description = "Mirrors an output onto a Wayland surface.";
+ description = "Mirrors an output onto a Wayland surface";
```
Perhaps even matching the upstream description:

> A simple Wayland output mirror client

Following: https://nixos.org/manual/nixpkgs/stable/#var-meta-description
