From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.6 -> 10.10.7
Date: Sun, 06 Apr 2025 12:01:45 +0000
Message-ID: <396414.c2781387566@nixpkgs.nixlore.dev>
In-Reply-To: <396414@nixpkgs.nixlore.dev>
References: <396414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396414#issuecomment-2781387566
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had time to test it, but the release notes say:

> Configurations behind a reverse proxy that did not explicitly configure trusted proxies will not work after this release. This was never a supported configuration, so please ensure you correct your configuration before upgrading. See [the updated docs here](https://jellyfin.org/docs/general/networking/#known-proxies) for more information.

Docs says:

> For jellyfin to know which reverse proxy is trusted, the IP, Hostname or Subnet has to be set in the Known Proxies (under Admin Dashboard -> Networking) setting.

Do you have `Known Proxies` set?
