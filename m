From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple hyprland problems after recent update of nixpkgs
Date: Mon, 23 Dec 2024 16:08:25 +0000
Message-ID: <367603.c2559961522@nixpkgs.nixlore.dev>
In-Reply-To: <367603@nixpkgs.nixlore.dev>
References: <367603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367603#issuecomment-2559961522
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake should no longer have issues, I've updated the entire dep tree yesterday to build with gcc14Stdenv. In nixpkgs this will take longer to propagate.
