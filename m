From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Fri, 12 Sep 2025 19:09:14 +0000
Message-ID: <423266.c3286526280@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#issuecomment-3286526280
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just copied everything from Debian 😓

Sorry, I meant the `rm` in our Nix code, of the stuff in `lib/build`.
Have you checked if we only need the `rm` and can get away w/o the patches?
