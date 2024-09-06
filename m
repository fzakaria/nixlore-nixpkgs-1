From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primme: init at 3.3-pre
Date: Fri, 06 Sep 2024 14:49:02 +0000
Message-ID: <340062.rc1747247495@nixpkgs.nixlore.dev>
In-Reply-To: <340062.patch.ca8c5b238466@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev> <340062.patch.ca8c5b238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062#discussion_r1747247495
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primme/default.nix b/pkgs/development/python-modules/primme/default.nix

Does the python package lack any files in the main package? It would be beneficial to only have one package with `buildPythonApplication` and use `toPythonModule`,
