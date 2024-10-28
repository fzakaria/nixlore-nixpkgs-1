From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 21:36:40 +0000
Message-ID: <351917.c2442679155@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2442679155
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done, although now that I see that stdenv differentiates between buildPlatform and hostPlatform, I don't know which of these two is showing stdenv.system (I assume host?).

I believe it reflects the host, although I cannot find it stated explicitly [in the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters) right now.
