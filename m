From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogun: disable failing tests
Date: Thu, 05 Dec 2024 13:37:04 +0000
Message-ID: <360883.c2520348949@nixpkgs.nixlore.dev>
In-Reply-To: <360883@nixpkgs.nixlore.dev>
References: <360883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360883#issuecomment-2520348949
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error on aarch64 is fixed, but now the darwin build timed out on ofborg. I don't see the time out when I compile locally, the tests run fast enough.
