From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dialect: 2.1.1 -> 2.2.0
Date: Fri, 08 Mar 2024 10:06:28 +0000
Message-ID: <292525.c1985407493@nixpkgs.nixlore.dev>
In-Reply-To: <292525@nixpkgs.nixlore.dev>
References: <292525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292525#issuecomment-1985407493
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks eval for me.

```bash
[...]
       error: attribute 'mainProgram' already defined at /home/x/.cache/nixpkgs-review/pr-294248-1/nixpkgs/pkgs/applications/misc/dialect/default.nix:91:5

       at /home/x/.cache/nixpkgs-review/pr-294248-1/nixpkgs/pkgs/applications/misc/dialect/default.nix:93:5:

           92|     platforms = platforms.linux;
           93|     mainProgram = "dialect";
             |     ^
           94|   };
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/dialect/default.nix#L86-L94
