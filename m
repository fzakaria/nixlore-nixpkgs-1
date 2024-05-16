From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.chromadb
Date: Thu, 16 May 2024 00:21:51 +0000
Message-ID: <312068.c2113689508@nixpkgs.nixlore.dev>
In-Reply-To: <312068@nixpkgs.nixlore.dev>
References: <312068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312068#issuecomment-2113689508
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it hits this, and crashes because logging hasn't been set up: https://github.com/microsoft/onnxruntime/issues/10038
