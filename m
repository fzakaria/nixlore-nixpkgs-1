From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins service depends on 2 versions of JDK
Date: Wed, 01 May 2024 13:40:05 +0000
Message-ID: <308053.c2088479562@nixpkgs.nixlore.dev>
In-Reply-To: <308053@nixpkgs.nixlore.dev>
References: <308053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308053#issuecomment-2088479562
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module defines an option that enables you to add additional software to the path with `services.jenkins.packages`  (https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=services.jenkins.packages) https://github.com/NixOS/nixpkgs/blob/576ecd43d3b864966b4423a853412d6177775e8b/nixos/modules/services/continuous-integration/jenkins/default.nix#L90

you could set that option to your desired packages so remove the "additional" jdk. if you dont like it.

If its reasonable to set a different jdk than which jenkins is running on is a questionable default tho on my opinion.
