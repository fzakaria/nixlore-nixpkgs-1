From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.ocl: 1.2.2 -> 1.2.3
Date: Mon, 06 Jan 2025 00:52:31 +0000
Message-ID: <367444.c2571828695@nixpkgs.nixlore.dev>
In-Reply-To: <367444@nixpkgs.nixlore.dev>
References: <367444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367444#issuecomment-2571828695
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail because ocl is a wrapper around OpenCL for Octave. I forgot to include OpenCL as a library. So obviously everything is broken. Slowly working on this.
