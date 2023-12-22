From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Fri, 22 Dec 2023 14:52:39 +0000
Message-ID: <267319.c1867778510@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#issuecomment-1867778510
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think it makes any sense. Now we have `mkDefault` with no explanation on when it makes sense to set it to `false`, unless this PR or the  other issue is found, which makes the changes mute.
