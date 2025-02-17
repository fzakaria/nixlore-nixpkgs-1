From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-machine-learning: disable test test_sets_default_sess_options
Date: Mon, 17 Feb 2025 19:29:14 +0000
Message-ID: <382896.c2663938207@nixpkgs.nixlore.dev>
In-Reply-To: <382896@nixpkgs.nixlore.dev>
References: <382896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382896#issuecomment-2663938207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This test fails when onnxruntime is built with cuda.

Then it shouldn't be disabled unconditionally.
Is there an upstream report of this?
