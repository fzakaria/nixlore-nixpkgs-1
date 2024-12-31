From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.nbmake
Date: Tue, 31 Dec 2024 20:10:04 +0000
Message-ID: <369767.c2566690757@nixpkgs.nixlore.dev>
In-Reply-To: <369767@nixpkgs.nixlore.dev>
References: <369767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369767#issuecomment-2566690757
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `  pytestFlagsArray = [ "--maxprocesses=1" ];`
