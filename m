From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcpkg: Linux arm64 requires VCPKG_FORCE_SYSTEM_BINARIES
Date: Mon, 19 Aug 2024 17:49:26 +0000
Message-ID: <335868.c2297112466@nixpkgs.nixlore.dev>
In-Reply-To: <335868@nixpkgs.nixlore.dev>
References: <335868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335868#issuecomment-2297112466
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guekka hmm, this is a good point. Maybe it is intended behaviour then. However, in the case of x86, I think vcpkg will download binaries meant for a normal linux distribution and those binaries will fail to run. If that's the case, then we need to ensure vcpkg will always pick system binaries. I'll try to find some time to investigate.
