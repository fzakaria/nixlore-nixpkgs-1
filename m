From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add sublist3r package for subdomain enumeration
Date: Sun, 03 Nov 2024 20:58:54 +0000
Message-ID: <353380.rc1827065295@nixpkgs.nixlore.dev>
In-Reply-To: <353380.patch.15e668d4cfd2@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev> <353380.patch.15e668d4cfd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380#discussion_r1827065295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "sublist3r";
> +  version = "1.1.0";  # Replace with the latest version or tag if necessary
> +
> +  src = fetchFromGitHub {
> +    owner = "aboul3la";
> +    repo = "Sublist3r";
> +    rev = "master";  # You can also use a specific commit or tag here
> +    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";  # Updated with actual hash

SRI hashes are the preferred way to define a hash nowadays.
