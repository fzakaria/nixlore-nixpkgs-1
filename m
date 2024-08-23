From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 17:13:14 +0000
Message-ID: <323355.c2307492264@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307492264
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building from master finishes and can be installed - YES, Good job!

**TODO for next release**
1) as we know from above the recommended packages are not installed. **(IMPORTANT TO 2.1.11)**

2) OpenGL testbench is compiled, but opengl plugins are not installed
test the compiled app: 
./result/lib/hardinfo2/modules/qgears2
./result/lib/hardinfo2/modules/qgears2 -gl
result:
qt.qpa.plugin: Cloud not find the Qt platform plugin "xcb" in ""

2) Service is not enabled and started

3) Service does not work correctly - it should modprobe 3 SPD modules (Does not happen). Should put a read of /proc/iomem and /proc/ioports into /tmp/ - they are empty - size=0.
