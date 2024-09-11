From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Wed, 11 Sep 2024 22:51:18 +0000
Message-ID: <341219.c2344837785@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2344837785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that native Linux titles do not necessarily use the steam-supplied runtime by default. Only Steam itself and games that explicitly opt into it use the steam-managed runtime. AFAIK, even Proton has only started using the linux runtime since version 6.

If all of that is still true, this would break old native Linux games that rely on the runtime's old libraries and likely Proton <6.

If I'm wrong about Proton, we could think about putting the runtime only in the non-small steam.
