From: "dsteckbeck" <dsteckbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LocalSend: Failed to load dynamic library 'librhttp.so'
Date: Fri, 18 Jul 2025 18:36:20 +0000
Message-ID: <375464.c3090332329@nixpkgs.nixlore.dev>
In-Reply-To: <375464@nixpkgs.nixlore.dev>
References: <375464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375464#issuecomment-3090332329
X-GitHub-Login: dsteckbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Play Store is disabled, the "android-google-play" built version of 1.16.1 throws up this error for on an older Android 6.0.1 device. This is not on NixOS. This may not be a Nix bug if librhttp features aren't integrated, and Nix package manager is the only app repository installed.
