From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross compilation onnxruntime
Date: Mon, 03 Mar 2025 06:45:07 +0000
Message-ID: <306042.c2693426667@nixpkgs.nixlore.dev>
In-Reply-To: <306042@nixpkgs.nixlore.dev>
References: <306042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306042#issuecomment-2693426667
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone had success now with crosscompiling onnxruntime for aarch64?  Even when pythonSupport is disabled, I tried a few things, but either ran into the cuda libraries being x86_64 (causing `error adding symbols: file in wrong format` like in the log above), or the `nvcc` binary from nativeBuildInputs being aarch64 that would ExecFormatError on x86_64 host.
