From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 28 Mar 2024 18:01:15 +0000
Message-ID: <292115.c2025808867@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2025808867
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you think that `extraScripts` should be best added? I'm currently thinking of adding them to `XDG_DATA_DIRS` in the environment for the wireplumber service. That way they should be able to override existing script files provided by wireplumber. So something like `/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-extra-scripts/share:/run/current-system/sw/share` as `XDG_DATA_DIRS` for the service.
