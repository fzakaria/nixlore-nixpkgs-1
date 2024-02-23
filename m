From: "TheK0tYaRa" <TheK0tYaRa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to display and/or start on unstable.hyprland or possibly through xwayland specifically
Date: Fri, 23 Feb 2024 13:03:45 +0000
Message-ID: <290752.c1961292386@nixpkgs.nixlore.dev>
In-Reply-To: <290752@nixpkgs.nixlore.dev>
References: <290752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290752#issuecomment-1961292386
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of the unstable branch steam:
```
# dmesg
...
[ 6766.736231] steamwebhelper[53472]: segfault at 0 ip 00007f808c172eab sp 00007ffc2add39c8 error 4 in libc.so.6[7f808c03d000+15b000] likely on CPU 3 (core 4, socket 0)
[ 6766.736242] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
[ 6776.678899] steamwebhelper[53616]: segfault at 0 ip 00007fee0f972eab sp 00007ffc6dafc2b8 error 4 in libc.so.6[7fee0f83d000+15b000] likely on CPU 6 (core 0, socket 0)
[ 6776.678910] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
[ 6860.365004] gldriverquery[54426]: segfault at 0 ip 00007f6a6a172eab sp 00007ffe367d15c8 error 4 in libc.so.6[7f6a6a03d000+15b000] likely on CPU 11 (core 6, socket 0)
[ 6860.365016] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
[ 6862.147686] steamwebhelper[54323]: segfault at 0 ip 00007f2f9a372eab sp 00007ffe461b1d58 error 4 in libc.so.6[7f2f9a23d000+15b000] likely on CPU 2 (core 2, socket 0)
[ 6862.147696] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
[ 6872.751423] steamwebhelper[54619]: segfault at 0 ip 00007fe539572eab sp 00007ffc16048978 error 4 in libc.so.6[7fe53943d000+15b000] likely on CPU 2 (core 2, socket 0)
[ 6872.751433] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
[ 6883.059865] steamwebhelper[54747]: segfault at 0 ip 00007fdeadd72eab sp 00007ffe5ad4fb88 error 4 in libc.so.6[7fdeadc3d000+15b000] likely on CPU 8 (core 2, socket 0)
[ 6883.059876] Code: f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 66 90 f3 0f 1e fa c4 41 01 ef ff 89 f8 09 f0 c1 e0 14 3d 00 00 00 f8 0f 87 25 03 00 00 <c5> fe 6f 07 c5 fd 74 0e c5 85 74 d0 c5 ed df c9 c5 fd d7 c9 ff c1
```
