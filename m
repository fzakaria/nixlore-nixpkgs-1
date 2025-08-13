From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Wed, 13 Aug 2025 22:16:58 +0000
Message-ID: <334984.c3186006866@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-3186006866
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quite surprised this PR and the discourse thread never saw each other. Even if this merged, the solution made here seems quite complex compared to what was made on discourse. Is there any reason to patching the CMake because of recent changes in the upstream project or was it intended from the start? (Did not try this PR yet as I am on Nixos Stable 24.11 and the latest config works great _on my machine_).
> 
> Nixos discourse : See link provided by the bot above Personal updated gist: https://gist.github.com/BBArikL/b389c4592d636380523e03ac423b77b3

The primary reason for patching CMake is to find the `kdePackages.qtweb*` packages without requiring them in `environment.systemPackages`.
