From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Sun, 17 Nov 2024 17:39:22 +0000
Message-ID: <312536.rc1845546697@nixpkgs.nixlore.dev>
In-Reply-To: <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev> <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#discussion_r1845546697
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmrc-paye-tools/package.nix b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ]);
> +  runScript = "${package}/rti.linux";
> +
> +  meta = with lib; {
> +    description = "HMRC Basic PAYE Tools";
> +    homepage = "https://www.gov.uk/basic-paye-tools";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

Most likely just a specific archicture.
