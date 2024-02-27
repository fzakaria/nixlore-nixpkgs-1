From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Tue, 27 Feb 2024 07:55:05 +0000
Message-ID: <291108.c1965972471@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-1965972471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No more slow dns resolution above 5s. Add an option to disable the last mdns entry and even make it the default.

The only function of this option is to add that entry.
On unstable the option got split into IPv4 and IPv6 and only IPv4 is recommended to be enabled according to upstream as IPv6 often times out, as you have observed.

Since this could be considered a breaking change, it didn't get backported.
