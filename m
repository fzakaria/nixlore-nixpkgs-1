From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `magma` doesn't set GPU_TARGET properly
Date: Sun, 17 Mar 2024 12:39:54 +0000
Message-ID: <296458.c2002448417@nixpkgs.nixlore.dev>
In-Reply-To: <296458@nixpkgs.nixlore.dev>
References: <296458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296458#issuecomment-2002448417
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli yeah.

also magma's CMakeLists.txt does not pass the flags properly to hipcc either, so some patching is also needed.
