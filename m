From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 22 Mar 2024 11:22:05 +0000
Message-ID: <282912.rc1535426846@nixpkgs.nixlore.dev>
In-Reply-To: <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev> <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#discussion_r1535426846
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oncalendar/default.nix b/pkgs/development/python-modules/oncalendar/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  checkPhase = ''
> +    ${python.interpreter} setup.py test
> +  '';
> +
> +  pythonImportsCheck = [ "oncalendar" ];
> +
> +  meta = with lib; {
> +    description = "";

A description would be nice.
