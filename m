From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Thu, 29 May 2025 09:39:03 +0000
Message-ID: <411530.c2918860189@nixpkgs.nixlore.dev>
In-Reply-To: <411530@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#issuecomment-2918860189
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please add `nixosTests` to the `encrypted-dns-server` package too now?

The package has a versionCheckHook to ensure the binary build process, the service integration does at least has port bind verification now. Can you help me out to understand your request? What is missing? A real-world end-to-end application layer/data test?
