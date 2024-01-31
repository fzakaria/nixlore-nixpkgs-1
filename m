From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 14.0.1 -> 15.0.0
Date: Wed, 31 Jan 2024 20:39:57 +0000
Message-ID: <284936.c1919919045@nixpkgs.nixlore.dev>
In-Reply-To: <284936@nixpkgs.nixlore.dev>
References: <284936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284936#issuecomment-1919919045
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most failures were irrelevant dependency failures. Let's check how it fares:

@GrahamcOfBorg build python311Packages.dask
