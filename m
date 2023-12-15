From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Fri, 15 Dec 2023 08:09:07 +0000
Message-ID: <272534.c1857452270@nixpkgs.nixlore.dev>
In-Reply-To: <272534@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#issuecomment-1857452270
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is really unnecessary. We should be relying on Pipewire's own config merging here, not trying to emulate it.
