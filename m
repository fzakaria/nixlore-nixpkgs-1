From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python311Packages.pytorch-metric-learning: refactor
Date: Wed, 03 Jul 2024 10:43:15 +0000
Message-ID: <324288.c2205765962@nixpkgs.nixlore.dev>
In-Reply-To: <324288@nixpkgs.nixlore.dev>
References: <324288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324288#issuecomment-2205765962
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refactoring is pretty lightweight, but the important bits for the backport are the disabled tests for CUDA, which currently make this package SIGABRT.
