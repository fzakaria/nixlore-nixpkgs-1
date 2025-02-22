From: "0xameer" <0xameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustowl
Date: Sat, 22 Feb 2025 04:22:35 +0000
Message-ID: <383059.c2676003184@nixpkgs.nixlore.dev>
In-Reply-To: <383059@nixpkgs.nixlore.dev>
References: <383059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383059#issuecomment-2676003184
X-GitHub-Login: 0xameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ve built it as following
hash ad rev are wrong but somehow it builds, I can't find it emacs though
```
 (epkgs.trivialBuild {
        pname = "rustowl";
        version = "v0.1.3";
        packageRequires = with pkgs; [ cargo rustfmt ];
        src = pkgs.fetchFromGitHub {
          owner = "cordx56";
          repo = "rustowl";
          rev = "b56fbab9754030959f605cccb5d1f2cf7dd07616";
          sha256 = "WHPV4VTq1/ahtJxRCN+qHHCYKE7YvJdyHNMesfhTM8Y=";
        };
      })
```
