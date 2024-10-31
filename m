From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-create-agent: init at 1.6.1
Date: Thu, 31 Oct 2024 12:47:39 +0000
Message-ID: <300694.rc1824398698@nixpkgs.nixlore.dev>
In-Reply-To: <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
References: <300694@nixpkgs.nixlore.dev> <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300694#discussion_r1824398698
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-X github.com/arduino/arduino-create-agent/version.versionString=${version}"
> +    "-X github.com/arduino/arduino-create-agent/version.commit=unknown"
> +  ];
> +
> +  doCheck = false; # require network connectivity
> +
> +  meta = {
> +    description = "The Arduino Create Agent";

```suggestion
    description = "Agent to upload code to any USB connected Arduino board directly from the browser";
```
