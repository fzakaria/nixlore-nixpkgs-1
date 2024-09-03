From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add which to stdenv
Date: Tue, 03 Sep 2024 03:56:10 +0000
Message-ID: <339152.c2325558213@nixpkgs.nixlore.dev>
In-Reply-To: <339152@nixpkgs.nixlore.dev>
References: <339152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339152#issuecomment-2325558213
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommended adding it to `nativeBuildInputs`, or patch the calls out. The needs of one package isn't a good reason to increase stdenv's footprint even more.
