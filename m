From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Mon, 30 Dec 2024 23:36:29 +0000
Message-ID: <368638.c2566009071@nixpkgs.nixlore.dev>
In-Reply-To: <368638@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#issuecomment-2566009071
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO if we wanted to distribute the prebuilt stuff, then it should be as a separate package, something like `bitwarden-desktop-bin`.

Though we should look into packaging from source before we do that
