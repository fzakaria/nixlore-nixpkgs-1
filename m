From: "carlocab" <carlocab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Wed, 20 Nov 2024 16:45:23 +0000
Message-ID: <355377.c2489087078@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2489087078
X-GitHub-Login: carlocab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix I suggested in https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2472096698 should resolve these failures, and remove the need to set `DYLD_LIBRARY_PATH` from #355853.
