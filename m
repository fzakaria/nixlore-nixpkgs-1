From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alass: remove
Date: Wed, 05 Mar 2025 16:04:18 +0000
Message-ID: <376639.c2701389674@nixpkgs.nixlore.dev>
In-Reply-To: <376639@nixpkgs.nixlore.dev>
References: <376639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376639#issuecomment-2701389674
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a `Cargo.lock` in an old format. We had to move to new Rust packaging tooling urgently because of changes in upstream Rust breaking our lock file hashes. This package consequently crossed the threshold from “unmaintained in a harmless way that causes no work for us” to “unmaintained in a way that causes maintenance burden and would require downstream maintenance to keep it working”. In this case there was also no interest from the listed Nixpkgs package maintainer in keeping it going.
