From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 08:31:51 +0000
Message-ID: <269104.c1822316645@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1822316645
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm on ungoogled-chromium.   I updated from https://github.com/NixOS/nixpkgs/commit/714e527a726c9613fca8e13586a1b19198d68d9b (Nov 10), where chromium was working perfectly; to https://github.com/NixOS/nixpkgs/commit/37e6adc926fc74e270e86a544a41aecabb0effb1 (Nov 21), then it breaks.
