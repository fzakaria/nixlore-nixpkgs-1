From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 07:15:58 +0000
Message-ID: <390989.c2735565446@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#issuecomment-2735565446
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Do you have an idea why `versionCheckHook` is stuck here? I get the same locally. I suspect the Go version to be the culprit, I will do further tests as soon as I can.
