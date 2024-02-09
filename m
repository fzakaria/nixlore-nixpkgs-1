From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Fri, 09 Feb 2024 23:30:58 +0000
Message-ID: <277255.c1936737318@nixpkgs.nixlore.dev>
In-Reply-To: <277255@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1936737318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, just two things to fix:

* Many assets in `share/OutFox/Appearance` are marked executable, please `chmod -x` them
* there is no desktop entry file, meaning OutFox will not show up in the start menu. Please add one
