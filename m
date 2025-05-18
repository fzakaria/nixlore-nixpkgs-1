From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl on macOS in non-default store + Gatekeeper enabled
Date: Sun, 18 May 2025 22:56:27 +0000
Message-ID: <293685.c2889257692@nixpkgs.nixlore.dev>
In-Reply-To: <293685@nixpkgs.nixlore.dev>
References: <293685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293685#issuecomment-2889257692
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is a general issue. I have several patches in my nixpkgs tree which result in mass rebuilds (such as https://github.com/NixOS/nixpkgs/pull/356585). I occasionally see build failures due to the libxml2 and xz binaries having broken signatures, though they go away once I force a rebuild by updating the derivation (e.g., [by setting `NIX_DEBUG`](https://github.com/al3xtjames/nixpkgs/commit/4e7ee4015e8ad39072004edab238de0789f35c15)).
