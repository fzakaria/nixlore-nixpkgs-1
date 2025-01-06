From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-streamdeck: init at 0.9.0
Date: Mon, 06 Jan 2025 01:59:38 +0000
Message-ID: <371284.c2572004306@nixpkgs.nixlore.dev>
In-Reply-To: <371284@nixpkgs.nixlore.dev>
References: <371284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371284#issuecomment-2572004306
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a versionCheckHook? It basically runs the binary with a flag and checks basically if the version is in the output.

It's for basic checking of runtime failures.
