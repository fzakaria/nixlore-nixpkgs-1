From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Thu, 10 Oct 2024 17:45:34 +0000
Message-ID: <347578.c2405705522@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2405705522
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you're getting at, I don't see anything unexpected: systemd sets the ambient capabilities to "CAP_NET_ADMIN, CAP_NET_RAW CAP_NET_BIND_SERVICE", then inheritable = permitted = effective = ambient and everything is in the bouding set.
