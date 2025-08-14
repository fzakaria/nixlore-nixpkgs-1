From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Thu, 14 Aug 2025 08:26:22 +0000
Message-ID: <419484.c3187463399@nixpkgs.nixlore.dev>
In-Reply-To: <419484@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#issuecomment-3187463399
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, consider adding
```nix
passthru = {
  updateScript = nix-update-script { };
};
```
