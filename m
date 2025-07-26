From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.18.1
Date: Sat, 26 Jul 2025 20:35:27 +0000
Message-ID: <340373.c3123362968@nixpkgs.nixlore.dev>
In-Reply-To: <340373@nixpkgs.nixlore.dev>
References: <340373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340373#issuecomment-3123362968
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like `libffi-39` is `libffi-3.4.0-rc2` with a few tweaks: https://github.com/apple-oss-distributions/libffi/blob/libffi-39/configure.ac#L5 . Let's see if there were any `automake`-elated fixes since. Worst case we might be able to use older `automake-1.16` just for `libffi-39`.
