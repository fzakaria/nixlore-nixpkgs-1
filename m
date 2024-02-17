From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: use callPackages
Date: Sat, 17 Feb 2024 11:55:31 +0000
Message-ID: <289260.c1949979893@nixpkgs.nixlore.dev>
In-Reply-To: <289260@nixpkgs.nixlore.dev>
References: <289260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289260#issuecomment-1949979893
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could expose mkFFmpeg to the top-level similar to how it's done with firefox's buildMozillaMach making it overridable, also would make some more stuff like src and meta part of the interface in that case.
