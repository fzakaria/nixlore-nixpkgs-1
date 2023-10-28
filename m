From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: switch to overrideSDK
Date: Sat, 28 Oct 2023 04:26:40 +0000
Message-ID: <263878.c1783694942@nixpkgs.nixlore.dev>
In-Reply-To: <263878@nixpkgs.nixlore.dev>
References: <263878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263878#issuecomment-1783694942
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build 'github:NixOS/nixpkgs?ref=pull/263878/head#qt5.qtbase' --system x86_64-darwin` succeeds for me now. I also dropped the part that switched to unversioned SDK references because it was causing ofborg-eval to fail.
