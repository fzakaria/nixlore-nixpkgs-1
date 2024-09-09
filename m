From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.terml: init at 0.0.1
Date: Mon, 09 Sep 2024 16:22:27 +0000
Message-ID: <340680.c2338550119@nixpkgs.nixlore.dev>
In-Reply-To: <340680@nixpkgs.nixlore.dev>
References: <340680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340680#issuecomment-2338550119
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval always happens, but borgo should automatically build the package. as it is we currently have to manually run

@ofborg build ocamlPackages.terml
@ofborg build ocamlPackages.terml.passthru.tests
