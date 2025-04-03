From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kas: No such file or directory: 'git'
Date: Thu, 03 Apr 2025 07:21:00 +0000
Message-ID: <383907.c2774716516@nixpkgs.nixlore.dev>
In-Reply-To: <383907@nixpkgs.nixlore.dev>
References: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907#issuecomment-2774716516
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to patch kas to work without FHS, but it's incredibly difficult and there is an issue after issue, so I eventually gave up. I don't know what is the nixpkgs policy on such packages; maybe it could be packaged to run in FHS or maybe it would be a better idea to move it to the nix-environments repository.
