From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Sat, 16 Aug 2025 13:58:24 +0000
Message-ID: <387158.c3193686281@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3193686281
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #428032 resolved their issue by patching the code. I could write a patch, which adds specific support for NixOS to `dynamicloader.cpp`, but that still leaves us with the issue related to the library names I mentioned previously, which would require even _more_ patching. It might be best to bring up this issue with upstream.

I've re-stated the need for help here: https://github.com/enzo1982/freac/discussions/659#discussioncomment-14125937
