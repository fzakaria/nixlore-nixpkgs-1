From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyproxy: allow listening on all interfaces
Date: Wed, 15 Jan 2025 13:10:10 +0000
Message-ID: <373870.c2592819689@nixpkgs.nixlore.dev>
In-Reply-To: <373870@nixpkgs.nixlore.dev>
References: <373870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373870#issuecomment-2592819689
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That listens on all IPv4 interfaces but not on all IPv6 interfaces. There needs to be no Listen option to listen on both.
