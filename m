From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rure: use only nix2 commands in the update script
Date: Mon, 14 Apr 2025 20:09:59 +0000
Message-ID: <398598.r2765543310@nixpkgs.nixlore.dev>
In-Reply-To: <398598@nixpkgs.nixlore.dev>
References: <398598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398598#pullrequestreview-2765543310
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-hash --to-sri` doesn't work in Nix 2.3, unfortunately, which is what I use.
