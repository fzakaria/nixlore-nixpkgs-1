From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Tue, 31 Dec 2024 19:35:42 +0000
Message-ID: <369631.c2566676674@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#issuecomment-2566676674
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised you could cross compile chip at all. The list of python dependencies mixes build and runtime dependencies. Also TIL about genricClosure, thanks.
