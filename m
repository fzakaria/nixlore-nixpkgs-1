From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:50:08 +0000
Message-ID: <302272.rc1554886494@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.475452a88fa3@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.475452a88fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix b/pkgs/servers/home-assistant/custom-components/smartthinq-sensors/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    charset-normalizer
> +    pycountry
> +    xmltodict
> +  ];
> +
> +  meta = with lib; {

changelog https://github.com/ollo69/ha-smartthinq-sensors/releases/tag/v0.39.0
