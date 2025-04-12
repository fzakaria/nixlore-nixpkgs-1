From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages "The version xx is missing in paclage addons"
Date: Sat, 12 Apr 2025 23:19:27 +0000
Message-ID: <397610.c2799077705@nixpkgs.nixlore.dev>
In-Reply-To: <397610@nixpkgs.nixlore.dev>
References: <397610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397610#issuecomment-2799077705
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lamarios I remember these being written in a weird way when we just refactored it. They were actually pulling the wrong set of add-ons!  Regardless I think we can treat them like the Google Play add-ons (which were accidentally being included), where we filter on version.
