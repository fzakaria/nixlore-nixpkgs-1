From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Thu, 10 Oct 2024 21:02:35 +0000
Message-ID: <336988.c2406032251@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2406032251
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understading of capabilities, that is only useful if the service is running as root and you want to restrict it. In this case it's already unpriviliged and the only capabilities it has are the one given in AmbientCapabilities. Anyway, I still don't understand what you're trying to achieve.
