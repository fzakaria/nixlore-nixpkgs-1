From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ucc with CUDA on unstable-small
Date: Mon, 30 Dec 2024 12:05:29 +0000
Message-ID: <369226.c2565396479@nixpkgs.nixlore.dev>
In-Reply-To: <369226@nixpkgs.nixlore.dev>
References: <369226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369226#issuecomment-2565396479
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please always report the actual package that is broken, not the package you're attempting to build as those aren't necessarily the same. Glancing at the log, the actually broken package is ucc. Please ping the relevant maintainers.
