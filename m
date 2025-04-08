From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 08 Apr 2025 18:42:17 +0000
Message-ID: <361571.c2787364368@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2787364368
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v6 has changed the config system to a single TOML file, which is nice and centralised but does mean redoing the config in the service module.

The dhcpd fork "FTL" now also serves the web server, which is slightly horrifying, but should simplify packaging somewhat.
