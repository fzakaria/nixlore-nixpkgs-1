From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 16 Apr 2025 14:04:06 +0000
Message-ID: <398667.c2809698415@nixpkgs.nixlore.dev>
In-Reply-To: <398667@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#issuecomment-2809698415
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that upstream [has packaged the tool](https://github.com/tale/headplane/blob/main/flake.nix#L31-L34) already. They even provide a [NixOS module](https://github.com/tale/headplane/blob/main/flake.nix#L67).

I don't 100% know what our policy is regarding this case, but it feels silly to add it to `nixpkgs`, because it adds maintenance burden here, and we will always lag behind upstream.
