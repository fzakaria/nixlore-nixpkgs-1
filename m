From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] paraview: fix strlcat symbol provided by glibc 2.38
Date: Thu, 07 Dec 2023 09:51:57 +0000
Message-ID: <272642.c1845025656@nixpkgs.nixlore.dev>
In-Reply-To: <272642@nixpkgs.nixlore.dev>
References: <272642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272642#issuecomment-1845025656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build paraview paraview.passthru.tests
