From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich on aarch64-linux
Date: Sun, 13 Oct 2024 19:10:24 +0000
Message-ID: <347911.c2409090889@nixpkgs.nixlore.dev>
In-Reply-To: <347911@nixpkgs.nixlore.dev>
References: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911#issuecomment-2409090889
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich and pgvecto-rs build successfully if I override the `services.postgres.package` to use the version from unstable. Seems that I raised a false alarm — thanks a lot for looking into this.
