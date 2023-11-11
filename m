From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sat, 11 Nov 2023 23:10:37 +0000
Message-ID: <265735.c1806940118@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#issuecomment-1806940118
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the `pypdfium2-bin` build as per upstream instructions: https://github.com/pypdfium2-team/pypdfium2/tree/30c60af438b7cd90e22d42dd2ba5bffdeb568c42#install-source-caller

I also added a test that checks that `doctr` successfully detects text.

This is ready for review now.
