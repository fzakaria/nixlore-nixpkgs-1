From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Wed, 10 Apr 2024 15:31:59 +0000
Message-ID: <301771.c2047869363@nixpkgs.nixlore.dev>
In-Reply-To: <301771@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#issuecomment-2047869363
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test `When directory creation is disabled, the service should fail to start` can be removed. This property trivially holds true for all services that use dirs created via `systemd.tmpfiles` and doesn't need to be tested.

Test removed!
