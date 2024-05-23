From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.135.2 -> 0.136.2
Date: Thu, 23 May 2024 07:58:12 +0000
Message-ID: <313886.c2126471121@nixpkgs.nixlore.dev>
In-Reply-To: <313886@nixpkgs.nixlore.dev>
References: <313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313886#issuecomment-2126471121
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, it fails to build with:

Apparently, `perl` is now needed to build openssl.
I added it to `nativeBuildInputs` and the build now succeeds.
