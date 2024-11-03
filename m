From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add sublist3r package for subdomain enumeration
Date: Sun, 03 Nov 2024 20:59:44 +0000
Message-ID: <353380.rc1827065394@nixpkgs.nixlore.dev>
In-Reply-To: <353380.patch.15e668d4cfd2@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev> <353380.patch.15e668d4cfd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380#discussion_r1827065394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "master";  # You can also use a specific commit or tag here
> +    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";  # Updated with actual hash
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ requests dnspython ];
> +
> +  meta = with lib; {
> +    description = "Fast subdomains enumeration tool for penetration testers";

Add `homepage` and `changelog` please.
