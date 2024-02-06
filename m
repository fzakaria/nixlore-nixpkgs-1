From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with opencl support)
Date: Tue, 06 Feb 2024 18:01:25 +0000
Message-ID: <286114.c1930482937@nixpkgs.nixlore.dev>
In-Reply-To: <286114@nixpkgs.nixlore.dev>
References: <286114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286114#issuecomment-1930482937
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `blasSupport` and `openclSupport` conflict. I think an assertion should be added to the package, or `blasSupport` should be disabled when `openclSupport` is selected.
