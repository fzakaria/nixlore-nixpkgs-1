From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyproxy: allow listening on all interfaces
Date: Wed, 15 Jan 2025 05:23:27 +0000
Message-ID: <373870.c2591677920@nixpkgs.nixlore.dev>
In-Reply-To: <373870@nixpkgs.nixlore.dev>
References: <373870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373870#issuecomment-2591677920
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not put Listen "0.0.0.0" ? 
This allows to listen to all interfaces.
