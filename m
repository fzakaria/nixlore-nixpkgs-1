From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gcloud storage sign-url error due to missing pyopenssl dependency
Date: Sat, 06 Apr 2024 05:19:18 +0000
Message-ID: <301986.c2040971287@nixpkgs.nixlore.dev>
In-Reply-To: <301986@nixpkgs.nixlore.dev>
References: <301986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301986#issuecomment-2040971287
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for analysing the issue thoroughly. Those google tools contain some of the worst code I've seen (not saying this lightly).
FWIW, I do have a complete fix, not sure it's a good enough fix for `nixpkgs`.
https://github.com/ahirner/nix-trickle/blob/main/overlays/google-cloud-sdk.nix
