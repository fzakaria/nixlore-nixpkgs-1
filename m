From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Sun, 07 Jan 2024 19:11:22 +0000
Message-ID: <278498.c1880145203@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1880145203
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could either of you please GC and check what `nixpkgs-review pr 278498` says?
> 
> Edit: Asking because it's not clear if both of you are using the same state of Nixpkgs that `nixpkgs-review` & OfBorg are using, which is [apparently something that requires extra attention with at least some `maven`-using packages](https://nixos.org/manual/nixpkgs/unstable/#stable-maven-plugins).
> 
> Edit2: Adding to the above: Your branch has maven 3.9.5, master has 3.9.6. [maven updates](https://github.com/NixOS/nixpkgs/pull/274758) involve an update to every `buildMavenPackage`-using derivation's `mvnHash`.
> 
> Edit3: You can take a look at how some [other](https://github.com/NixOS/nixpkgs/pull/245931) [inits](https://github.com/NixOS/nixpkgs/pull/251015) have solved this issue by making the projects' pom files more deterministic.

Sorry for my ignorance. How update maven to 3.9.6? Do I need to use unstable repository?
