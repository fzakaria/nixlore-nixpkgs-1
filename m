From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.black: increase file descriptor limit
Date: Mon, 28 Oct 2024 00:45:15 +0000
Message-ID: <351747.c2440268553@nixpkgs.nixlore.dev>
In-Reply-To: <351747@nixpkgs.nixlore.dev>
References: <351747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351747#issuecomment-2440268553
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drafting as https://github.com/NixOS/nixpkgs/pull/351783 would fix but also seems that hydra is not properly setting the file descriptor limits. local builds show limits much higher than 256.
