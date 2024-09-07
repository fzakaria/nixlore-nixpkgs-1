From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencv with cuda support
Date: Sat, 07 Sep 2024 23:36:27 +0000
Message-ID: <338315.c2336481797@nixpkgs.nixlore.dev>
In-Reply-To: <338315@nixpkgs.nixlore.dev>
References: <338315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338315#issuecomment-2336481797
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo you can use an overlay, set `cudaPackages = cudaPackage_12_3` to downgrade cuda to 12.3.
