From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomanagedocker: 1.4 -> 1.5
Date: Fri, 10 Jan 2025 17:38:33 +0000
Message-ID: <367842.c2583332290@nixpkgs.nixlore.dev>
In-Reply-To: <367842@nixpkgs.nixlore.dev>
References: <367842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367842#issuecomment-2583332290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding `versionCheckHook` and `passthru.updateScript` please ?

See this example: https://github.com/NixOS/nixpkgs/blob/97568a3e7f6575eb1c7f605ae0feb6b1d29d0afb/pkgs/by-name/gl/glpi-agent/package.nix#L118-L126
