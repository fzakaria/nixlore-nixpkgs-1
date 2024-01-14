From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: wrap with FHSEnv
Date: Sun, 14 Jan 2024 15:17:12 +0000
Message-ID: <280833.c1890980326@nixpkgs.nixlore.dev>
In-Reply-To: <280833@nixpkgs.nixlore.dev>
References: <280833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280833#issuecomment-1890980326
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested running the application using `nixpkgs-review`. Tested creating a new project, and generating the code. The login window opened, it didn't take in my key presses very well. I had to type the same key multiple times before it accepted a key. Very annoying for the password, but I would consider this a bug in the app, not the nix configuration.
> 
> From what I can tell, it's working as expected, and the mentioned bug is resolved.

  I found copy/paste to be best solution for credentials input.
  I have a feeling those issues are related to GPU acceleration in JxBrowser i.e. Chromium.
  It's possible to disable hwaccel by using chrome  cmdline flags, but exec string is hardcoded in STM32CubeMX and since login is required only once I think it's not worth to pursue further.

Thanks for testing and review.
