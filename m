From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildPythonPackage: Enable direct attribute overriding via overrideAttrs (the non-staging ones)
Date: Sun, 28 Sep 2025 09:41:38 +0000
Message-ID: <376372.c3342716954@nixpkgs.nixlore.dev>
In-Reply-To: <376372@nixpkgs.nixlore.dev>
References: <376372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376372#issuecomment-3342716954
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add informative error message when `passthru` is emptied or overwritten during `<pkg>.overrideAttrs` overriding.
