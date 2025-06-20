From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-cbindgen: Fix failure when attempting to find Cargo, refactor to finalAttrs, add maintain
Date: Fri, 20 Jun 2025 16:23:23 +0000
Message-ID: <418465.c2992189519@nixpkgs.nixlore.dev>
In-Reply-To: <418465@nixpkgs.nixlore.dev>
References: <418465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418465#issuecomment-2992189519
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may need to target staging. But as it is on nixpkgs it is broken. The current passthru tests most likely work since rustc and cargo are on PATH in the build environments.
