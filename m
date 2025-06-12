From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Thu, 12 Jun 2025 01:17:02 +0000
Message-ID: <413095.c2964694621@nixpkgs.nixlore.dev>
In-Reply-To: <413095@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#issuecomment-2964694621
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to review the produced artifacts. Everything is gathered into `$out/else` and you have explicitly removed anything that makes this useful as a traditional library. Should this be distributed with nixpkgs? Can you explain and document how this might be used?
