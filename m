From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Tue, 28 Jan 2025 21:10:03 +0000
Message-ID: <372991.c2620062271@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991#issuecomment-2620062271
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the update, I just have one question: Does this derivation currently work (if i copy it from your repo) with the latest version of war thunder?

Yes, it currently works out of the box as is. Most of what im doing now is long term QOL type stuff as well as cleaning up the debug comments as i go since they wont be needed later.

EDIT: to add, ive been working on another project along side this one thats been eating alot of my time up lately though so ive not made progress on it as fast i would have liked.

It's for a pkg called ComfyUI with Stable Diffusion that has a particularly challenging python3 base underneath. Ive been tackling resolving the dependencies on build with a script but im also having to go through and nixify alot of the functions that were sloppily done in the first place and just dont work with Nix as is.

I'll prioritize tryna get this fixed by tomorrow before i continue with stable diffusion + webui
