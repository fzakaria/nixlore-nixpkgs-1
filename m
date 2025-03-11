From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kicad
Date: Tue, 11 Mar 2025 12:32:29 +0000
Message-ID: <325952.c2714007767@nixpkgs.nixlore.dev>
In-Reply-To: <325952@nixpkgs.nixlore.dev>
References: <325952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325952#issuecomment-2714007767
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was fixed by https://github.com/NixOS/nixpkgs/pull/325726 and https://github.com/NixOS/nixpkgs/pull/336124

It just isn't cached due to the size of the logs.
