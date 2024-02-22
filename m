From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: fix proper hostname handling
Date: Thu, 22 Feb 2024 00:16:48 +0000
Message-ID: <274560.c1958434291@nixpkgs.nixlore.dev>
In-Reply-To: <274560@nixpkgs.nixlore.dev>
References: <274560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274560#issuecomment-1958434291
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s1341 why there is requirement for `ntp` in this module? This module override my default `networking.timeServers`
```
    services.ntp.servers = singleton cfg.server;
    services.ntp.enable = true;
```
