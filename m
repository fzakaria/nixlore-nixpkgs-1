From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] tor-browser: 13.0.5 -> 13.0.6, mullvad-browser: 13.0.4 -> 13.0.6
Date: Fri, 08 Dec 2023 11:32:34 +0000
Message-ID: <272857.c1847025707@nixpkgs.nixlore.dev>
In-Reply-To: <272857@nixpkgs.nixlore.dev>
References: <272857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272857#issuecomment-1847025707
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this, I've realized that #269889 also affects 23.05 now.
I've triggered a new backport PR for it: #272885
