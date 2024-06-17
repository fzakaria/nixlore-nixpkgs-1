From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Mon, 17 Jun 2024 15:40:05 +0000
Message-ID: <306712.c2173742395@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712#issuecomment-2173742395
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because bash always seems a bit dark magic to me, i'll have to base my comment on your issue description instead. Will this always override the boot JDK for all IDEs as long as you have one laying around in the correct directory? That seems like it could be rather problematic on updates? It also kinda goes against Nix's whole "Everything is deterministic/isolated/reproducible" thought?

I know the IDE already has a way of controlling this internally, could we do something so that can work correctly instead, or is that was this attempts to do?
