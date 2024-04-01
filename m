From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: make packages configurable
Date: Mon, 01 Apr 2024 18:47:28 +0000
Message-ID: <300751.c2030344387@nixpkgs.nixlore.dev>
In-Reply-To: <300751@nixpkgs.nixlore.dev>
References: <300751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300751#issuecomment-2030344387
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the problem with `with pkgs` here? The top-level `with lib` is to blame.
