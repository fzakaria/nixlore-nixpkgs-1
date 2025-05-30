From: "viceebun" <viceebun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Fri, 30 May 2025 16:03:33 +0000
Message-ID: <410796.c2922786537@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2922786537
X-GitHub-Login: viceebun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few of the image previewers, notably Sixel, are not in the stable versions of Ranger, not allowing terminals like Foot to be able to use any image previewer. Before 25.05, this was a compelling reason that nixpkgs bundled 1.9.3-unstable rather than 1.9.3.
