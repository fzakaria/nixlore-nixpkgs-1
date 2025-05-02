From: "msyds" <msyds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbb: init at 1.3.200
Date: Fri, 02 May 2025 20:06:00 +0000
Message-ID: <403484.c2848018696@nixpkgs.nixlore.dev>
In-Reply-To: <403484@nixpkgs.nixlore.dev>
References: <403484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403484#issuecomment-2848018696
X-GitHub-Login: msyds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I'm no longer sure this is possible. Nbb works fine with the nodePackages infrastructure since it's pre-built, but the current state of Clojure support in Nixpkgs makes it otherwise unfeasible. From those GH projects/discussions, I assume nodePackages contributions are currently unwanted? Unfortunately, I think that means I'm closing this for now.

For others who stumble upon this: it should be pretty easy to package Nbb on your own via Clj-nix or the builds published to Npm. My struggle here is that neither currently seems appropriate for Nixpkgs (would love to hear that I'm wrong o_o).
