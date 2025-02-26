From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use regular wrapper
Date: Wed, 26 Feb 2025 11:54:57 +0000
Message-ID: <385148.c2684747783@nixpkgs.nixlore.dev>
In-Reply-To: <385148@nixpkgs.nixlore.dev>
References: <385148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385148#issuecomment-2684747783
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--run` flags in the wrapper seems to slip out of the review process quite easily. Could we add a package test (maybe under `firefox.tests`) to guard it?
