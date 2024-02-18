From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.1 -> 0.1.2
Date: Sun, 18 Feb 2024 19:14:22 +0000
Message-ID: <289578.c1951418464@nixpkgs.nixlore.dev>
In-Reply-To: <289578@nixpkgs.nixlore.dev>
References: <289578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289578#issuecomment-1951418464
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual says this:

> Exception: If the application has cargo git dependencies, the cargoHash/cargoSha256 approach will not work, and you will need to copy the Cargo.lock file of the application to nixpkgs and continue with the next section for specifying the options of thecargoLock section.
