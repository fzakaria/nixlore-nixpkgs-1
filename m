From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: init at 23.1.0
Date: Tue, 29 Oct 2024 10:41:30 +0000
Message-ID: <349046.c2443857855@nixpkgs.nixlore.dev>
In-Reply-To: <349046@nixpkgs.nixlore.dev>
References: <349046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349046#issuecomment-2443857855
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've tried rebasing on top of https://github.com/NixOS/nixpkgs/pull/344438 and remove the reverts, it works well, so if the other PR lands first, we should remove the `fetchpatch2` calls.
