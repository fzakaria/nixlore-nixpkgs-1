From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddCudaCompatRunpath: badPlatforms broken
Date: Tue, 13 May 2025 15:39:02 +0000
Message-ID: <405031.c2877012732@nixpkgs.nixlore.dev>
In-Reply-To: <405031@nixpkgs.nixlore.dev>
References: <405031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405031#issuecomment-2877012732
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

This was the intended effect, although now I'm reconsidering my premises. I meant to leave just enough logic for the derivation to pass CI checks. Maybe we should enforce a stricter standard, because that'd improve the developer experience: Connor already started this conversation in https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2876988780, let's proceed there
