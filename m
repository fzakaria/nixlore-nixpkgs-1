From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waybar
Date: Mon, 23 Sep 2024 16:08:26 +0000
Message-ID: <342717.c2368742699@nixpkgs.nixlore.dev>
In-Reply-To: <342717@nixpkgs.nixlore.dev>
References: <342717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342717#issuecomment-2368742699
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had this error, but I too was not using nixpkgs waybar, this is just a current bug for waybar 0.11.4 in this flake I'm using:  https://github.com/Alexays/Waybar/tree/a3e7031fe25421c1f64d4b88ce2298bbd6dd2324

Locking to a specific version (which I should've been doing already) such as 0.11.0 should fix this.
