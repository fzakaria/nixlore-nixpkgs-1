From: "nilomind-code" <nilomind-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: XnViewMP Image and Video management
Date: Sat, 29 Nov 2025 09:25:39 +0000
Message-ID: <339634.c3591503945@nixpkgs.nixlore.dev>
In-Reply-To: <339634@nixpkgs.nixlore.dev>
References: <339634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339634#issuecomment-3591503945
X-GitHub-Login: nilomind-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, how can i install that?
`nix-shell -p xnviewmp` gives me an error. 
i also get an error when puting it in my configuration.nix file.

```
       error: attribute 'xnviewmp' missing
       at /etc/nixos/configuration.nix:131:5:
          130|     gnumeric
          131|     pkgs.xnviewmp
             |     ^
          132|     ];
```

```
       error: undefined variable 'xnviewmp'
       at /etc/nixos/configuration.nix:132:5:
          131| #    pkgs.xnviewmp
          132|     xnviewmp
             |     ^
          133|     ];
```
