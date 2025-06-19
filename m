From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Thu, 19 Jun 2025 13:26:13 +0000
Message-ID: <406307.r2943018253@nixpkgs.nixlore.dev>
In-Reply-To: <406307@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#pullrequestreview-2943018253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropped the x86_64-linux eval system change in favor of waiting for https://github.com/NixOS/nixpkgs/pull/406825, but everything else should be good to go now that I've updated the pin.

Do we still need to wait for #406825 or has the required change maybe already been merged (since I have been splitting off smaller parts repeatedly)?

Is there anything else, especially from the latest comments, that you'd want to address / change in here?

We just had #418153, too, so making eval work on darwin would be valuable to others, too.
