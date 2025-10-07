From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-dcap-default-qpl: init at version 1.21
Date: Tue, 07 Oct 2025 09:25:10 +0000
Message-ID: <338278.c3375970551@nixpkgs.nixlore.dev>
In-Reply-To: <338278@nixpkgs.nixlore.dev>
References: <338278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338278#issuecomment-3375970551
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on sgx-sdk, which seems to be broken since the CMake 4 update. https://logs.ofborg.org/?key=nixos/nixpkgs.338278&attempt_id=f6abadb1-8660-4473-8c34-b235acdd25b0

So I can't test the package at the moment.
