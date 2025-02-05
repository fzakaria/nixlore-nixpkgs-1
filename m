From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: translateLocally: fails to run on x86_64 without AVX-512
Date: Wed, 05 Feb 2025 15:14:45 +0000
Message-ID: <379579.c2637186783@nixpkgs.nixlore.dev>
In-Reply-To: <379579@nixpkgs.nixlore.dev>
References: <379579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379579#issuecomment-2637186783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if all of our Hydra builders have AVX-512

We generally build x86_64-linux on two 4th gen EPYC machines, so they should always have AVX512.
