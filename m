From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: rename `lib.licenses.apsl{10,20}` -> `lib.licenses.apple-psl{10,20}`
Date: Mon, 08 Apr 2024 17:26:13 +0000
Message-ID: <301930.c2043287976@nixpkgs.nixlore.dev>
In-Reply-To: <301930@nixpkgs.nixlore.dev>
References: <301930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301930#issuecomment-2043287976
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash the commits switching packages to the new name into the commit where it was renamed, and move the commits changing to asl20 so that they happen before the rename, so we don't cause bisection annoyances.
