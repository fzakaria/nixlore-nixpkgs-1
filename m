From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Thu, 07 Dec 2023 00:40:42 +0000
Message-ID: <272565.r1768902772@nixpkgs.nixlore.dev>
In-Reply-To: <272565@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#pullrequestreview-1768902772
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked https://api.github.com/user/47993, `githubId` seems to match

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
  > Ran `pulseaudio-control output`, `pulseaudio-control listen` and `pulseaudio-control up` successfully
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

Result of `nixpkgs-review pr 272565` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- polybar-pulseaudio-control

Looks good to me :+1:

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
