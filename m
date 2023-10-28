From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 12:34:10 +0000
Message-ID: <263848.c1783797114@nixpkgs.nixlore.dev>
In-Reply-To: <263848@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#issuecomment-1783797114
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

peazip has plugins, I'm wondering if they should come with this package. Since you need to install them in `res/bin` where `res` is in the same folder as the peazip executable, you can't install them with additional packages.
