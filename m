From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Fri, 31 Oct 2025 23:29:38 +0000
Message-ID: <380543.c3475222599@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#issuecomment-3475222599
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this work onto origin/master as of very recently in https://github.com/nagisa/nixpkgs/pull/new/onnx-openvino-rebase. For linking problems a relevant issue is https://github.com/microsoft/onnxruntime/issues/26283, which I made a minimal patch for too in my branch.

The tests for immich-machine-learning still fail on my machine, but no longer for the linking failure reasons (but rather what seems to be general ML non-determinism, given that ort falls back to CPU executor in build environment anyway?)
