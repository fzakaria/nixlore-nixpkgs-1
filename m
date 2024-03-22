From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 22 Mar 2024 11:21:41 +0000
Message-ID: <282912.rc1535426456@nixpkgs.nixlore.dev>
In-Reply-To: <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev> <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#discussion_r1535426456
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oncalendar/default.nix b/pkgs/development/python-modules/oncalendar/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "cuu508";
> +    repo = "oncalendar";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-eQYxOnL4/TJbY/nijcPl8TqK2MrwcdISKGfZQoI7828=";
> +  };
> +

```suggestion
```

Remove extra blank line
