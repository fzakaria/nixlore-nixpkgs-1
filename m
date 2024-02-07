From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter.passthru.updateScript: add quotes in nix template
Date: Wed, 07 Feb 2024 17:40:31 +0000
Message-ID: <284583.c1932558150@nixpkgs.nixlore.dev>
In-Reply-To: <284583@nixpkgs.nixlore.dev>
References: <284583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284583#issuecomment-1932558150
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Though I think just changing the name of the template files to not end in `.nix`(so they wouldn't need to be a valid nix file in the first place) is a better idea.
This PR did that already https://github.com/NixOS/nixpkgs/pull/285353
