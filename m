From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktorrent missing toolbar buttons
Date: Sat, 20 Apr 2024 18:48:50 +0000
Message-ID: <305420.c2067754458@nixpkgs.nixlore.dev>
In-Reply-To: <305420@nixpkgs.nixlore.dev>
References: <305420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305420#issuecomment-2067754458
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it looks for kxmlgui5 directory while nixpkgs seem to force kxmlgui6
https://github.com/NixOS/nixpkgs/blob/c64f61e478b237f2f903d9e2596baa67cfa19ad9/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh#L44
