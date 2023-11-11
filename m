From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Sat, 11 Nov 2023 12:32:18 +0000
Message-ID: <266592.c1806804844@nixpkgs.nixlore.dev>
In-Reply-To: <266592@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#issuecomment-1806804844
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably consider to actually replace the old rtl-sdr package with this package (instead of adding as a new package). If I understand it correctly, the osmocom branch is a maintained branch of the same codebase.
