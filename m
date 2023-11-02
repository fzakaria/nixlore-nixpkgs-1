From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 08:03:44 +0000
Message-ID: <264419.c1790245536@nixpkgs.nixlore.dev>
In-Reply-To: <264419@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#issuecomment-1790245536
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually have another question about the dependencies. This program doesn't really work without "joycond" running. Should that be added as a dependency as well, or should that be left to the user?

The nixos option [services.joycond.enable](https://search.nixos.org/options?channel=23.05&show=services.joycond.enable&from=0&size=50&sort=relevance&type=packages&query=joycond) already handles this. Therefore that option should be added as an assertion to the new nixos option. See e.g. https://github.com/NixOS/nixpkgs/blob/8d6c37354eabdc098ee9808553e835a888b92ade/nixos/modules/security/ipa.nix#L118-L127
