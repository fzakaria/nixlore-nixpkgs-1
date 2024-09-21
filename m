From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.chromadb
Date: Sat, 21 Sep 2024 01:40:33 +0000
Message-ID: <312068.c2364849626@nixpkgs.nixlore.dev>
In-Reply-To: <312068@nixpkgs.nixlore.dev>
References: <312068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312068#issuecomment-2364849626
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to https://github.com/microsoft/onnxruntime/issues/10038 . Perhaps onnxruntime cannot access  /sys/devices/system/cpu/possible in the build environment, and this causes chromadb to fail to import during the build of chromadb.
