From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 05:31:16 +0000
Message-ID: <369304.c2568712490@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568712490
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't work 
```
       error: syntax error, unexpected '.'
       at /nix/store/p8ckw6jagsw4ng12ramzv50limcllkvl-source/pkgs/by-name/ep/epson-escpr/package.nix:38:15:
           37|     echo $src
           38|     cd ${src//.tar.gz/};
```
`${..}` is for nix variable substitution
