From: "fundon" <fundon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gettext on aarch64-darwin
Date: Mon, 13 Nov 2023 11:27:22 +0000
Message-ID: <267188.c1807977757@nixpkgs.nixlore.dev>
In-Reply-To: <267188@nixpkgs.nixlore.dev>
References: <267188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267188#issuecomment-1807977757
X-GitHub-Login: fundon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I have tested that if I build the downloaded `gettext` alone,  it compiles successfully.

Is it because of the missing `xz` command?
