From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Sun, 23 Mar 2025 02:56:15 +0000
Message-ID: <381867.c2745984237@nixpkgs.nixlore.dev>
In-Reply-To: <381867@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#issuecomment-2745984237
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird is your latest change working for you okay? I realized that [106c717](https://github.com/NixOS/nixpkgs/commit/106c717727c8413387c01f9f016ed2a988dbce65) worked great for me but with [2e98a58](https://github.com/NixOS/nixpkgs/commit/2e98a58c22e797e759dbaa3e0427846fa9cfbbdd) I'm getting an error about undefined not being a function in `pocket-id-frontend.service` when I attempt to login. It's possible that I'm doing something wrong. Or it could be that it's because I've applied your patch onto the latest nixpkgs-unstable, and if that's the case then it might become problematic once merged.
