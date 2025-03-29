From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduit: add global.registration_token option
Date: Sat, 29 Mar 2025 08:13:18 +0000
Message-ID: <267930.c2763227233@nixpkgs.nixlore.dev>
In-Reply-To: <267930@nixpkgs.nixlore.dev>
References: <267930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267930#issuecomment-2763227233
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should encourage to put secrets in the nix store. We should probably rather expose `serviceConfig.EnvironmentFile`.
