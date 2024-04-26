From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: fix pypdf support, add r2pipe
Date: Fri, 26 Apr 2024 14:23:55 +0000
Message-ID: <302569.c2079499219@nixpkgs.nixlore.dev>
In-Reply-To: <302569@nixpkgs.nixlore.dev>
References: <302569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302569#issuecomment-2079499219
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (specifically f4ed855c24c13495a68b352fc7c39acb15dc0447) broke diffoscope build (see [Hydra](https://hydra.nixos.org/build/257637760)); found via bisect and confirmed by reverting and getting successful build.
