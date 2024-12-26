From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove services.opensnitch.settings.Ebpf option
Date: Thu, 26 Dec 2024 17:19:47 +0000
Message-ID: <368378.c2562966971@nixpkgs.nixlore.dev>
In-Reply-To: <368378@nixpkgs.nixlore.dev>
References: <368378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368378#issuecomment-2562966971
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I totally overlooked https://github.com/NixOS/nixpkgs/blob/6c90912761c43e22b6fb000025ab96dd31c971ff/nixos/modules/services/security/opensnitch.nix#L210 where the settings are being written to json. This obviously means this does not work and the option is, in fact, not unused. Sorry!
