From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Wed, 17 Jan 2024 11:40:50 +0000
Message-ID: <281101.c1895635528@nixpkgs.nixlore.dev>
In-Reply-To: <281101@nixpkgs.nixlore.dev>
References: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101#issuecomment-1895635528
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I have created an issue for `tensorflowWithCuda` build issue: https://github.com/NixOS/nixpkgs/issues/281364.

`davinci-resolve` does not use CUDA but it's a large package and it fails consistently with the  error mentioned here.

To create multiple connections like `axel` multiple `curl` processes should be used. So, it's not possible to replicate. Other than that, there is no difference AFAIK.
