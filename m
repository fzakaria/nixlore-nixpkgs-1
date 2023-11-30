From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: 0.43.1 -> 0.44.1
Date: Thu, 30 Nov 2023 11:24:28 +0000
Message-ID: <271107.c1833574215@nixpkgs.nixlore.dev>
In-Reply-To: <271107@nixpkgs.nixlore.dev>
References: <271107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271107#issuecomment-1833574215
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, created demo-project and run preview - had to fix chmod for newly created project:
```
find . -type f -exec chmod 644 {} +
```
---

New output that seems to not effect the usage but may be looked into in the future:
```
[174764:1130/121827.573415:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[174764:1130/121827.573443:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
```
---

1 package built:
publii

Result of `nixpkgs-review pr 271107` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- publii
