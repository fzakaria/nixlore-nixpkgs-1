From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge: move to by-name, improve on Darwin and no Python
Date: Tue, 31 Dec 2024 20:31:47 +0000
Message-ID: <367807.c2566699609@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807#issuecomment-2566699609
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report (on staging no less!). I'm going to take a closer look today. I suspect that it's https://github.com/NixOS/nixpkgs/pull/355789 (which makes `fontforge` be a shell script, not an ELF executable.)
