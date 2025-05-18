From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Sun, 18 May 2025 07:01:23 +0000
Message-ID: <406517.c2888816201@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2888816201
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @OPNA2608 before merging, let's please move all OCR-specific code into its own python module so that the machine class only need to import one simple method.
