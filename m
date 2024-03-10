From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 11:26:34 +0000
Message-ID: <294622.rc1518826063@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1518735993@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1518735993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518826063
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/xephem/default.nix b/pkgs/applications/science/astronomy/xephem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    xorg.libXt
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "XEphem";
> +    repo = "XEphem";
> +    rev = "v${version}";
> +    url = "https://github.com/XEphem/XEphem/archive/refs/tags/${version}.tar.gz";

```
trying https://github.com/XEphem/XEphem/archive/v4.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```
