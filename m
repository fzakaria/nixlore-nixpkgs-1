From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 11:33:36 +0000
Message-ID: <323355.c2306902185@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2306902185
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**SUCCESS**

**The following patches are added to hardinfo2 master/Next Release:**
1. PACKAGING fix for distros without /etc/os-release
https://github.com/hardinfo2/hardinfo2/commit/bd5ef6c6eca0a8ff5b53987a765d331c46a5b84e

2. FIX Disabled binreloc for all distros
https://github.com/hardinfo2/hardinfo2/commit/cf3bda721086b1d865d9874cff26da408e0e67d0

3. FIX Added NixOS distro detection
https://github.com/hardinfo2/hardinfo2/commit/93795c46b3dee6218d3ddeec3312dc768c57ac41

4. FIX hardcoded theme datadirs fixed
https://github.com/hardinfo2/hardinfo2/commit/96d27e70fa410408a0740bde1172dc15668e8c13

**Seams working fine now**


@bjornfor @Sigmanificient 

1. Please continue work on submitting the nix file for 2.1.11 thanx
   Note 4 patches for 2.1.11 are in the previous messages. Here is a package for all: 
[nix_hardinfo2.tgz](https://github.com/user-attachments/files/16728161/nix_hardinfo2.tgz)


2. Please if you could also help getting nix ready for next release with service and QT5 OpenGL.
How do I add QT5 build requirements to nix file: libqt5opengl5-dev qtbase5-dev, that are needed for next stable/master repo (rev="refs/heads/master")?

/hwspeedy
