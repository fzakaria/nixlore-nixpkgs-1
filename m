From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: fix font config patch
Date: Tue, 30 Apr 2024 03:23:25 +0000
Message-ID: <307832.c2084302057@nixpkgs.nixlore.dev>
In-Reply-To: <307832@nixpkgs.nixlore.dev>
References: <307832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307832#issuecomment-2084302057
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does work, but can we use `substituteInPlace` instead (with `--replace-fail`)? This will both be easier to read and will help us catch if the file changes again.
