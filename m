From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 08:29:24 +0000
Message-ID: <396754.r2745932905@nixpkgs.nixlore.dev>
In-Reply-To: <396754@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#pullrequestreview-2745932905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking much better indeed! Thank you @Guelakais 

Also, as this is an executable tool, create a file at `pkgs/by-name/co/colcon/package.nix` containing the single line:
```nix
{ python3Packages }: with python3Packages; toPythonApplication colcon
```
