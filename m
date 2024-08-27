From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.8.0 -> 7.8.1
Date: Tue, 27 Aug 2024 17:08:38 +0000
Message-ID: <334950.c2313101019@nixpkgs.nixlore.dev>
In-Reply-To: <334950@nixpkgs.nixlore.dev>
References: <334950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334950#issuecomment-2313101019
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah makes sense, it is still disabled by default in settings, and I'd say the main benefit of disabling it in the derivation is just a smaller closure size.
