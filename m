From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.facedancer: 2019.3.2 -> 3.0.4
Date: Wed, 06 Nov 2024 21:02:54 +0000
Message-ID: <353404.rc1831704703@nixpkgs.nixlore.dev>
In-Reply-To: <353404.patch.d4e3e1a37829@nixpkgs.nixlore.dev>
References: <353404@nixpkgs.nixlore.dev> <353404.patch.d4e3e1a37829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353404#discussion_r1831704703
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
> @@ -2,36 +2,53 @@
> [...]
> -  meta = with lib; {
> -    description = "library for emulating usb devices";
> -    homepage = "https://greatscottgadgets.com/greatfet/";
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ mog ];
> +  meta = {
> +    description = "A library for implementing your own USB device in Python, supported by a hardware peripheral such as Cynthion or GreatFET";
> +    homepage = "https://github.com/greatscottgadgets/facedancer";

Homepage is good, please add a changelog
