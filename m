From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Wed, 10 Apr 2024 10:25:01 +0000
Message-ID: <301771.r1991325943@nixpkgs.nixlore.dev>
In-Reply-To: <301771@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#pullrequestreview-1991325943
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Test `When directory creation is disabled, the service should fail to start` can be removed.
This property trivially holds true for all services that use dirs created via `systemd.tmpfiles` and doesn't need to be tested.
