From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-allusive: install manpage, fix meta
Date: Tue, 17 Oct 2023 02:21:45 +0000
Message-ID: <261530.c1765551771@nixpkgs.nixlore.dev>
In-Reply-To: <261530@nixpkgs.nixlore.dev>
References: <261530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261530#issuecomment-1765551771
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #246386 for why `meta.mainProgram` should be preserved. Installing manpage and setting `meta.platforms` should be self-explanatory.
