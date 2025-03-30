From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Sun, 30 Mar 2025 13:14:24 +0000
Message-ID: <394028.c2764558817@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2764558817
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see #334726 for why this isn't the current behavior. This should not be merged as is

i see, however this PR *only* installs the browser if `.package` is set to a package, leaving the default behavior of the `programs.chromium` module intact

however if its still isn't applicable perhaps we could add an option other than `.enable` to install (and enable) the chromium browser? Perhaps something like `.enableBrowser`, How does that sound to you?
