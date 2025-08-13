From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Wed, 13 Aug 2025 13:57:58 +0000
Message-ID: <387158.c3184054955@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3184054955
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/428032 resolved their issue by patching the code. I could write a patch, which adds specific support for NixOS to `dynamicloader.cpp`, but that still leaves us with the issue related to the library names I mentioned previously, which would require even _more_ patching. It might be best to bring up this issue with upstream.
