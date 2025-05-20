From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Tue, 20 May 2025 08:30:20 +0000
Message-ID: <408602.c2893447574@nixpkgs.nixlore.dev>
In-Reply-To: <408602@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#issuecomment-2893447574
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am approving this, because it works. Though I am not convinced that this cherry pick is a useful practice. And it basically adds a `Cargo.lock` file back into the repo.

I agree. I don't like adding a `Cargo.lock` back into nixpkgs either. If that's not worth it, maybe we can close this PR and revisit the diff only concerning the `checkPhase` once the beta drops.
