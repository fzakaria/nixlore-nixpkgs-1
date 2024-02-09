From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] add pkgConfigModules metadata to some dependencies of gtk
Date: Fri, 09 Feb 2024 14:04:46 +0000
Message-ID: <285125.c1935991058@nixpkgs.nixlore.dev>
In-Reply-To: <285125@nixpkgs.nixlore.dev>
References: <285125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285125#issuecomment-1935991058
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are a few dependencies of gtk which need `meta.pkgConfigModules`, see eldritch-cookie/nixpkgs#1.

Here is the dependency chart I got from pkgconf:

![pc-gtk4](https://github.com/NixOS/nixpkgs/assets/1019641/12b3b858-d93a-460c-982f-8287a7b1d370)
