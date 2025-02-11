From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor fails for duplicate versions of same crate
Date: Tue, 11 Feb 2025 01:08:27 +0000
Message-ID: <359340.c2649596343@nixpkgs.nixlore.dev>
In-Reply-To: <359340@nixpkgs.nixlore.dev>
References: <359340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359340#issuecomment-2649596343
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now a patch to the lock file was added to work around this: https://github.com/NixOS/nixpkgs/blob/19224425817fb5368492bea791c7f434c6d2422c/pkgs/by-name/ru/rustdesk-flutter/update-cargo-lock.patch
