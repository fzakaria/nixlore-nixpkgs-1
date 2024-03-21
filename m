From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Thu, 21 Mar 2024 14:55:05 +0000
Message-ID: <296866.c2012521541@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2012521541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lower numbers mean higher priority. eg. mkForce has 50 and the default is 1000 if I read it correctly. See https://github.com/NixOS/nixpkgs/blob/26e86978b29223a3a229666b98492fbcd675e5b8/lib/modules.nix#L1019-L1024
