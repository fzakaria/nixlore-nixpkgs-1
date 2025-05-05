From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Mon, 05 May 2025 15:06:45 +0000
Message-ID: <265771.c2851310628@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2851310628
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Have you been able to build this on the libsoup-updates branch? I've been trying but I don't think I have the memory needed to build `webkitgtk-2.48.1+abi=4.1` and `gst-plugins-rs-0.13.5` seems to be getting stuck during the check phase.
> > 
> > 
> > Seems to work for me :3 just updated the PR
> 
> Yep, builds fine now! Not sure what was getting stuck before.
> 
> Ran into a few issues testing it.
> 
>     * Trying to join any VC gets stuck on RTC connecting
> 
>     * The built-in RPC server isn't working correctly with shelterpc, it prints warnings that the insecure connection to "ws://127.0.0.1:1337/" is being blocked.
> 
>     * There's some weird formatting going on with server folders (not sure if this is an upstream issue)
>       ![image](https://private-user-images.githubusercontent.com/62124625/440208875-2dd8e957-a313-4b05-b7dc-fbdbd3097220.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDY0NTc4MjcsIm5iZiI6MTc0NjQ1NzUyNywicGF0aCI6Ii82MjEyNDYyNS80NDAyMDg4NzUtMmRkOGU5NTctYTMxMy00YjA1LWI3ZGMtZmJkYmQzMDk3MjIwLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA1MDUlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNTA1VDE1MDUyN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTg0NGNhNGRmNWNkY2U3NjgxMjU5NzEyMjk4ZWRmMzk1MzNkOWU4MzliZWE3NWVmYWEyNzVkNmI4NGU5ODcyYWYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.rjqBOLWzqHOaWNWw3urGTHCZ-5-NpYWHFZN46KpcADA)

The VC is an upstream issue I think, upstream still needs some work in getting VCs working on Linux :3
