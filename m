From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: 1.1.16 -> 1.1.17
Date: Wed, 10 Apr 2024 10:33:34 +0000
Message-ID: <303071.c2047170083@nixpkgs.nixlore.dev>
In-Reply-To: <303071@nixpkgs.nixlore.dev>
References: <303071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303071#issuecomment-2047170083
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try adding `passthru.updateScript = nix-update-script { };` to see if this will be picked up by r-ryantm in the future.
