From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: mark as broken on darwin
Date: Sat, 11 Jan 2025 21:48:46 +0000
Message-ID: <372517.c2585456239@nixpkgs.nixlore.dev>
In-Reply-To: <372517@nixpkgs.nixlore.dev>
References: <372517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372517#issuecomment-2585456239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled away all the cleanup stuff and left only the addition of `darwin` to `meta.badPlatforms`.
So normally, we could merge this directly.
