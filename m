From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: SteamVR setup script fails silently. Cause: hardcoded shebang
Date: Tue, 14 Jan 2025 19:35:40 +0000
Message-ID: <373819.c2590951660@nixpkgs.nixlore.dev>
In-Reply-To: <373819@nixpkgs.nixlore.dev>
References: <373819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373819#issuecomment-2590951660
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam runs in a fhsenv, where /bin/bash does in fact exist.
