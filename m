From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Mon, 11 Dec 2023 23:36:05 +0000
Message-ID: <273397.rc1423239103@nixpkgs.nixlore.dev>
In-Reply-To: <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.patch.fc004b09e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1423239103
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix

There are three instances of `environment.NUT_CONFPATH` in this file. Are they still needed? 

`environment.NUT_STATEPATH = "/var/lib/nut";` is also set. Is that still needed, or should it follow the wrapper approach?
