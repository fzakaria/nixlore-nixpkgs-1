From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 02:21:36 +0000
Message-ID: <368404.c2563243840@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563243840
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may also be nice to pull `glslang`, `spriv-cross`, and `simdutf` as well since we have them in Nixpkgs: https://github.com/ghostty-org/ghostty/blob/35b9ceee2116331b83c0c86269394e2545070b0f/build.zig#L271-L280

I'm not prepared to make such large changes to the code in the package. That's something best taken upstream to get a proper build option to use the system version.
