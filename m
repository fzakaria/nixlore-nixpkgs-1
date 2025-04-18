From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Fri, 18 Apr 2025 15:55:17 +0000
Message-ID: <394028.c2815690673@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2815690673
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello @eclairevoyant :)) so I read about the lib function that you mentioned (`mkRenamedOptionModuleWith`) and I understand how to work with it but one little thing that I don't understand is that, for which options do I use it for, because I've only refactored the existing options and I haven't renamed any so I don't know (except for implementing a new `programs.chromium.policies` option; I would assume, use it to rename `.extraOpts` with `.policies` but I still wanted to confirm)
