From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Thu, 08 Feb 2024 22:01:28 +0000
Message-ID: <286172.c1935002137@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1935002137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we now drop the registration script, if the clientListener has no bind addresses. :shrug:
