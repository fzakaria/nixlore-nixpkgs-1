From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Sun, 22 Jun 2025 09:07:24 +0000
Message-ID: <418212.c2994061448@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2994061448
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now be fixed on stable by reverting the bump and on master by updating to a fixed version. After having tested the updated linux-firmware on unstable for a few days/weeks, we will backport to stable.
