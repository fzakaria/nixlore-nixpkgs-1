From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: "your c++ library is too old to run venmic"
Date: Tue, 07 May 2024 20:35:22 +0000
Message-ID: <309897.c2099264203@nixpkgs.nixlore.dev>
In-Reply-To: <309897@nixpkgs.nixlore.dev>
References: <309897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309897#issuecomment-2099264203
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be the glibc that is shipped by NixOS 23.11. I am not 100% sure why this issue is present, because I would expect venmic to inherit the glibc that's used to launch Vesktop in the first place (which should be one from unstable).

If you were to move your system to unstable (or 24.05 soon) it should be fixed.
