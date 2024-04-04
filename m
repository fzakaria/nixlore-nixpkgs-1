From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: require mounts for bind mount host paths
Date: Thu, 04 Apr 2024 20:11:54 +0000
Message-ID: <297517.r1981046386@nixpkgs.nixlore.dev>
In-Reply-To: <297517@nixpkgs.nixlore.dev>
References: <297517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297517#pullrequestreview-1981046386
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi, this makes sense to me.

It also matches the `hostPath`/`mountPoint` implementation in https://github.com/NixOS/nixpkgs/blob/fd281bd6b7d3e32ddfa399853946f782553163b5/nixos/modules/virtualisation/nixos-containers.nix#L342-L345

Do you think you could also add a VM test for your change?
I think that would be great and very helpful.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
