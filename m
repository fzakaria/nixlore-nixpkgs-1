From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpeas2 cannot find lua lgi package
Date: Fri, 05 Apr 2024 16:38:33 +0000
Message-ID: <301380.c2040234055@nixpkgs.nixlore.dev>
In-Reply-To: <301380@nixpkgs.nixlore.dev>
References: <301380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301380#issuecomment-2040234055
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yes, that fixes it, thanks!

libpeas2 builds when cherry picking b8be0164260e61c1859d12b5d973c0f3f67d379c and c55b4dbcd2af7ff8065ee4fece2c8793427ec88b onto nixos-unstable.
