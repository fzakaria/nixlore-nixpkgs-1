From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some more fixes and improvements
Date: Wed, 28 Feb 2024 21:21:44 +0000
Message-ID: <291655.c1969941955@nixpkgs.nixlore.dev>
In-Reply-To: <291655@nixpkgs.nixlore.dev>
References: <291655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291655#issuecomment-1969941955
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu do you remember the reasons for why withOpengl, withRtmp and withTensorflow are disabled? Would like to add a comment for the reason and if there is none, I would try enabling them in the full variant.
