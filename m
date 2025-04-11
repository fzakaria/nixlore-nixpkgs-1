From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Fri, 11 Apr 2025 18:36:59 +0000
Message-ID: <397826.c2797748908@nixpkgs.nixlore.dev>
In-Reply-To: <397826@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826#issuecomment-2797748908
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing @three ! Unfortunate that `pnpm prune` breaks that, probably they marked a normal dependency as a development dependency and should be resolved upstream, but I don't have the time to further debug it.
