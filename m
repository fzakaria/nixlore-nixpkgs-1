From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Sun, 22 Jun 2025 03:18:06 +0000
Message-ID: <418314.c2993905705@nixpkgs.nixlore.dev>
In-Reply-To: <418314@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#issuecomment-2993905705
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> QT_PLUGIN_PATH= ./results/opencl-caps-viewer-x86_64-linux/bin/OpenCLCapsViewer 
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
Application start
Trying to load library from libOpenCL.so
Found library in libOpenCL.so
Got valid function pointer for clGetPlatformIDs
Loading OpenCL function pointers
"Could not get platform count!"
```

Doesn't work for me, and I have no idea...
