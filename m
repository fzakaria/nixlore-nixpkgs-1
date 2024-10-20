From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mosh
Date: Sun, 20 Oct 2024 14:14:02 +0000
Message-ID: <349449.c2424993752@nixpkgs.nixlore.dev>
In-Reply-To: <349449@nixpkgs.nixlore.dev>
References: <349449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349449#issuecomment-2424993752
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out this is a regression of abseil-cpp 20240722 which was introduced in https://github.com/abseil/abseil-cpp/pull/1710 and fixed by https://github.com/abseil/abseil-cpp/pull/1738 which is not yet in an upstream release of abseil.
