From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 04 May 2025 18:53:13 +0000
Message-ID: <265771.c2849365321@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2849365321
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have you been able to build this on the libsoup-updates branch? I've been trying but I don't think I have the memory needed to build `webkitgtk-2.48.1+abi=4.1` and `gst-plugins-rs-0.13.5` seems to be getting stuck during the check phase.
> 
> Seems to work for me :3 just updated the PR

Yep, builds fine now! Not sure what was getting stuck before. 

Ran into a few issues testing it.
- Trying to join any VC gets stuck on RTC connecting
- The built-in RPC server isn't working correctly with shelterpc, it prints warnings that the insecure connection to "ws://127.0.0.1:1337/" is being blocked.
- There's some weird formatting going on with server folders (not sure if this is an upstream issue)
![image](https://github.com/user-attachments/assets/2dd8e957-a313-4b05-b7dc-fbdbd3097220)
