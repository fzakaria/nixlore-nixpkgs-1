From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: `proton` (built from source)
Date: Wed, 21 May 2025 13:33:02 +0000
Message-ID: <409340.c2897988832@nixpkgs.nixlore.dev>
In-Reply-To: <409340@nixpkgs.nixlore.dev>
References: <409340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409340#issuecomment-2897988832
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those Protons are designed to be built with Steam's runtime, and not the system's libraries. For using with the system's libraries, there used to be Wine-GE, but now that has been deprecated in favor of UMU, which now also uses bubblewrap with a custom runtime.
The whole idea is for them to be redistributable and identical between all distros.
