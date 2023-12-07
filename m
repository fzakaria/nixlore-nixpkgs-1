From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Thu, 07 Dec 2023 15:51:24 +0000
Message-ID: <272554.rc1419179960@nixpkgs.nixlore.dev>
In-Reply-To: <272554.rc1418741390@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev> <272554.rc1418741390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#discussion_r1419179960
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "Open-source electronics prototyping platform";
> +    homepage = "https://www.arduino.cc/en/software";
> +    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
> +    license = licenses.agpl3;
> +    mainProgram = "arduino-ide";
> +    maintainers = with maintainers; [ clerie ];
> +    platforms = [ "x86_64-linux" ];

I trust people to find out that there are Darwin binaries for it. So I don't think we need an explicit comment about this.

Whoever wants to package the Darwin binaries should just open a PR then.
