From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: init at 3.0.3
Date: Mon, 14 Apr 2025 06:26:34 +0000
Message-ID: <348137.c2800598966@nixpkgs.nixlore.dev>
In-Reply-To: <348137@nixpkgs.nixlore.dev>
References: <348137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348137#issuecomment-2800598966
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the program works, it can be merged.

Could mark darwin as broken though:

```
       >   • Installing frontend dependencies: Done.
       >   • Compiling frontend: Done.
       >   • Compiling application:   ERROR   exec: "sysctl": executable file not found in $PATH
       >
       >   ERROR   exec: "sysctl": executable file not found in $PATH
       >  ♥   If Wails is useful to you or your company, please consider sponsoring the project:
       > https://github.com/sponsors/leaanthony
       For full logs, run 'nix log /nix/store/aw5kh0jwx5qz5sdy6g3gdm1z21dizqba-satisfactorymodmanager-3.0.3-go-modules.drv'.
```
