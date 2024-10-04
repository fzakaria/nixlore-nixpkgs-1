From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-tauri package can not be used to build appimages for tauri apps
Date: Fri, 04 Oct 2024 06:53:12 +0000
Message-ID: <295720.c2392954863@nixpkgs.nixlore.dev>
In-Reply-To: <295720@nixpkgs.nixlore.dev>
References: <295720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295720#issuecomment-2392954863
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm, I still get the same error. I haven't tried the cargo-tauri.hook  method from here https://github.com/tauri-apps/tauri/issues/8535  yet, nor do i know if this solves my problem ;).

I have updated to the newest tauri version  tauri-cli 2.0.0-rc.18  to test this.

can do all the rest debian packages, rpm, binaries eerythig no problem. Just the AppImage doesn't get build ;).
