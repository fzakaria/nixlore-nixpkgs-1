From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Thu, 05 Sep 2024 12:31:12 +0000
Message-ID: <339709.c2331435570@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709#issuecomment-2331435570
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: attribute 'zenity' missing
       at /home/qbit/.cache/nixpkgs-review/pr-339709-1/nixpkgs/pkgs/development/tools/glamoroustoolkit/default.nix:90:7:
           89|     binPath = lib.makeBinPath [
           90|       pkgs.gnome.zenity   # File selection dialog
             |       ^
           91|     ];
```

Something else is amiss :D
