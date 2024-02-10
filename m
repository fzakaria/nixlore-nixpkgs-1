From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wolfram-notebook: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Sat, 10 Feb 2024 21:00:17 +0000
Message-ID: <279311.c1937132654@nixpkgs.nixlore.dev>
In-Reply-To: <279311@nixpkgs.nixlore.dev>
References: <279311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279311#issuecomment-1937132654
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the same fix won't fix the issue of wolfram-notebook. The following command raises the same error as before:
```shell
LD_LIBRARY_PATH=/nix/store/vw8rfrcf4rqc72a5z6lzy4sgn7p6c11z-dbus-1.14.10-lib/lib /nix/store/c15my4jb8faf3wqsalnrc35rnpygvybk-wolfram-engine-13.3.0/bin/wolfram -script /nix/store/07p925pzcv7p4byykv331h0msx5agf21-wolfram-for-jupyter-kernel-0.9.2/share/Wolfram/WolframLanguageForJupyter/Resources/KernelForWolframLanguageForJupyter.wl /home/ulysses/data/jupyter/Untitled.ipynb ScriptInstall
```
