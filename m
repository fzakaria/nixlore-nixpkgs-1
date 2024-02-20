From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add proposed upstream fix for split-window regression
Date: Tue, 20 Feb 2024 20:24:33 +0000
Message-ID: <289789.c1955008638@nixpkgs.nixlore.dev>
In-Reply-To: <289789@nixpkgs.nixlore.dev>
References: <289789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289789#issuecomment-1955008638
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we certain we wanted to merge this? What mechanism is in place for this not just breaking once the tmux package gets upgraded in nixpkgs next time?

We trust in the people performing the upgrade testing the software before pushing PR?
