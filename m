From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 13:00:19 +0000
Message-ID: <294504.c2186528318@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2186528318
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to myself to investigate: https://github.com/NixOS/nixpkgs/pull/322025#issuecomment-2186485384 mentions that we still have `-dev` references via CONFIGURE_ARGS in the default output here. This was not supposed to happen, IIRC.
