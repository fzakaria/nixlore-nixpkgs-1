From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sun, 21 Dec 2025 22:05:44 +0000
Message-ID: <350065.c3679603267@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#issuecomment-3679603267
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the release notes, adding a line for the NixOS module should be fine. For example in `nixos/doc/manual/release-notes/rl-2605.section.md` you could add something like:
```
- [shoko](https://shokoanime.com/), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
```
