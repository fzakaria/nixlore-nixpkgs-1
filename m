From: "pingponghero12" <pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gmsh
Date: Fri, 03 Jan 2025 00:12:17 +0000
Message-ID: <370244.c2568544641@nixpkgs.nixlore.dev>
In-Reply-To: <370244@nixpkgs.nixlore.dev>
References: <370244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370244#issuecomment-2568544641
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked and it also doesn't work on my machine.

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`
```

### Build log
```
[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/string.c.o
/build/gmsh-4.13.1-source/contrib/metis/GKlib/string.c: In function 'gk_str2time':
/build/gmsh-4.13.1-source/contrib/metis/GKlib/string.c:506:7: error: implicit declaration of>
  506 |   if (strptime(str, "%m/%d/%Y %H:%M:%S", &time) == NULL)
      |       ^~~~~~~~
      |       strftime
make[2]: *** [CMakeFiles/shared.dir/build.make:6558: CMakeFiles/shared.dir/contrib/metis/GKl>
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:774: CMakeFiles/shared.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
[gmsh_build_log.txt](https://github.com/user-attachments/files/18295405/gmsh_build_log.txt)
