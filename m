From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.4.3 -> 0.5.0
Date: Thu, 28 Mar 2024 13:34:33 +0000
Message-ID: <299629.rc1542993158@nixpkgs.nixlore.dev>
In-Reply-To: <299629.patch.b06108483e72@nixpkgs.nixlore.dev>
References: <299629@nixpkgs.nixlore.dev> <299629.patch.b06108483e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299629#discussion_r1542993158
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix

Should be able to remove the following code now:

https://github.com/NixOS/nixpkgs/blob/fd1ead327f7a0706c360a43ec8823d8d55d2c937/pkgs/development/tools/rust/dioxus-cli/default.nix#L40-L48
