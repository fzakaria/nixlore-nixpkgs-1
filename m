From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pimsync: 0.1.0 -> 0.2.0
Date: Sat, 08 Feb 2025 23:01:25 +0000
Message-ID: <380387.c2645974805@nixpkgs.nixlore.dev>
In-Reply-To: <380387@nixpkgs.nixlore.dev>
References: <380387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380387#issuecomment-2645974805
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry and thanks for the explanation. Yes, you're right keeping `PIMSYNC_VERSION` is the right approach here. It ensures the correct version is embedded in the binary when building from the Nix package, since we won't have git history available. The previous implementation 1973f78 is clean and follows common Nix packaging patterns. Let's keep it as is.
