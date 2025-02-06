From: "Dillonb" <Dillonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd in clangStdenv unable to find standard library. [pp_file_not_found] Line 1: 'iostream' file not found
Date: Thu, 06 Feb 2025 21:30:41 +0000
Message-ID: <378923.c2641096364@nixpkgs.nixlore.dev>
In-Reply-To: <378923@nixpkgs.nixlore.dev>
References: <378923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378923#issuecomment-2641096364
X-GitHub-Login: Dillonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deng232 If you haven't already figured this out, you need to ensure your clangd is coming from the `clang-tools` package. The one from stdenv or any of the other clang packages doesn't work.
