From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Tue, 22 Apr 2025 18:32:38 +0000
Message-ID: <400078.c2822156507@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2822156507
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `sdl3-image` on master aarch64-darwin (thank you friend who gave me access) has some spooky fails:
```
error: derivation '/nix/store/crs28np80c1bz33q3siz7npj12lvrm7m-sdl3-image-3.2.4.drv' may not be deterministic: output '/nix/store/4qa91nji0f79r0r1m7cign3yisd545ci-sdl3-image-3.2.4-lib' differs
```

Similarly, building libavif:
```
error: derivation '/nix/store/vyi7w750x9am8j5gpa8375ip1nb0iyl2-libavif-1.2.1.drv' may not be deterministic: output '/nix/store/pwr20l7ffbc9njbyivlpsx5hh4w7jlzl-libavif-1.2.1' differs
```

I'll second the request to just merge this and figure out the darwin brokenness some other way. @GaetanLepage pinging you, you seem to have a lot of fun with broken darwin builds and you were also touching sdl-adjacent things recently.
