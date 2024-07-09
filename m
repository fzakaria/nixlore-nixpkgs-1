From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 09 Jul 2024 18:08:46 +0000
Message-ID: <325844.c2218345471@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2218345471
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it’s flaky on other platforms too, but going by Hydra it seems like it’s worse on macOS for whatever reason. Just wanted to scope the patch to the observed breakage (and avoid generating even more builds on `master`).
