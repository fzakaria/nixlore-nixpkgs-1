From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tide configure not present in $PATH
Date: Sun, 28 Jan 2024 22:54:59 +0000
Message-ID: <284624.c1913749146@nixpkgs.nixlore.dev>
In-Reply-To: <284624@nixpkgs.nixlore.dev>
References: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624#issuecomment-1913749146
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to manually install tide 6.1.1 from github like this:
```
      {
        name = "tide";
        src = pkgs.fetchFromGitHub {
          owner = "IlanCosman";
          repo = "tide";
          rev = "a34b0c2809f665e854d6813dd4b052c1b32a32b4";
          sha256 = "sha256-ZyEk/WoxdX5Fr2kXRERQS1U1QHH3oVSyBQvlwYnEYyc=";
        };
      }
```
And I was able to run "tide configure" and make tide usable.
![image](https://github.com/NixOS/nixpkgs/assets/50653464/4dd98e05-6d33-4594-897b-5e88ac48700c)
