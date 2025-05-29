From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 00:15:24 +0000
Message-ID: <411870.rc2112954674@nixpkgs.nixlore.dev>
In-Reply-To: <411870.rc2112933288@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.rc2112933288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2112954674
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "pulsar-client-python";
> +    tag = "v${version}";
> +    hash = "sha256-M8Y72VgtPdM80AO9jRyyyOFW6wQ7dbKH33alLWcTLV8=";
> +  };
> +
> +  build-system = [

🤦🏻‍♀️ sorted it out properly
