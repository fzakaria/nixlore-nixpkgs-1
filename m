From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.craft-application: 4.4.0 -> 4.5.0
Date: Mon, 09 Dec 2024 10:53:24 +0000
Message-ID: <363440.c2527582149@nixpkgs.nixlore.dev>
In-Reply-To: <363440@nixpkgs.nixlore.dev>
References: <363440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363440#issuecomment-2527582149
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure for snapcraft was due to `python-apt`, which a simple version bump to the latest upstream version fixes. Re-running build and will then merge.
