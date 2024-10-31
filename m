From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-create-agent: init at 1.6.1
Date: Thu, 31 Oct 2024 09:44:12 +0000
Message-ID: <300694.rc1824162258@nixpkgs.nixlore.dev>
In-Reply-To: <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
References: <300694@nixpkgs.nixlore.dev> <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300694#discussion_r1824162258
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "The Arduino Create Agent";
> +    homepage = "https://github.com/arduino/arduino-create-agent";
> +    changelog = "https://github.com/arduino/arduino-create-agent/releases/tag/${version}";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ kilimnik ];

```suggestion
  meta = {
    description = "The Arduino Create Agent";
    homepage = "https://github.com/arduino/arduino-create-agent";
    changelog = "https://github.com/arduino/arduino-create-agent/releases/tag/${version}";
    license = lib.licenses.agpl3Plus;
    maintainers = with lib.maintainers; [ kilimnik ];
```
