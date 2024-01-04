From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libaccounts-glib: 1.24 -> 1.26 + some more accounts-sso cleanup
Date: Thu, 04 Jan 2024 16:37:04 +0000
Message-ID: <278673.c1877411202@nixpkgs.nixlore.dev>
In-Reply-To: <278673@nixpkgs.nixlore.dev>
References: <278673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278673#issuecomment-1877411202
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just copying what I wrote in matrix - e-d-s shouldn't depend on libaccounts-glib since about 5 years ago[1] and the only remaining reference[2] seems to just be something that was forgotten in cleanup. I'd drop the dependency from e-d-s here or in a separate PR. I'll also open an MR upstream to drop that last mention just for clarity.

[1] https://gitlab.gnome.org/GNOME/evolution-data-server/-/commit/66121edf92f8babe8de8d970faf2155ca8824c07
[2] https://gitlab.gnome.org/GNOME/evolution-data-server/-/blame/3.50.1/CMakeLists.txt#L119
