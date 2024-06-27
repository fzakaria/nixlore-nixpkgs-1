From: "Birdy2014" <Birdy2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Thu, 27 Jun 2024 22:13:52 +0000
Message-ID: <321623.c2195754662@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2195754662
X-GitHub-Login: Birdy2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to have something to do with this mealie commit: https://github.com/mealie-recipes/mealie/commit/445754c5d844ccf098f3678bc4f3cc9642bdaad6

Mealie 1.9.0 works when the commit is reverted: https://github.com/Birdy2014/nixos-config/blob/4d9925c230ab7088e913c8e666f8529435db9f6c/hosts/seidenschwanz/services/mealie.nix#L8-L19
