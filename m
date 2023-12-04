From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-good is missing soup, needed for radiotray-ng
Date: Mon, 04 Dec 2023 23:09:54 +0000
Message-ID: <271960.c1839690189@nixpkgs.nixlore.dev>
In-Reply-To: <271960@nixpkgs.nixlore.dev>
References: <271960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271960#issuecomment-1839690189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please try 
```sh
nix run github:NixOS/nixpkgs/4d054ee68c41c3eeeeaf4d7ca44512c3274c1397#radiotray-ng
```
and see if that fixes the problem for radiotray-ng
