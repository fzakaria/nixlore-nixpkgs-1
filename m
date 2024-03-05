From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry with python 3.8 `sphinx-7.2.6 not supported for interpreter python3.8`
Date: Tue, 05 Mar 2024 10:54:36 +0000
Message-ID: <268731.c1978487430@nixpkgs.nixlore.dev>
In-Reply-To: <268731@nixpkgs.nixlore.dev>
References: <268731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268731#issuecomment-1978487430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're removing Python 3.8 before the NixOS 24.05 merge, so time is probably better spent on porting your code to a newer release.

- #285779
