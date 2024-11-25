From: "thomasfinstad" <thomasfinstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virtualisation.containers` uses outdated configuration format
Date: Mon, 25 Nov 2024 20:05:40 +0000
Message-ID: <280288.c2498928137@nixpkgs.nixlore.dev>
In-Reply-To: <280288@nixpkgs.nixlore.dev>
References: <280288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280288#issuecomment-2498928137
X-GitHub-Login: thomasfinstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a proposed solution: https://github.com/NixOS/nixpkgs/pull/358180
I like how this seems a fair bit future proof compared to duplicating the entire config structure, lessening maintenance work if the format ever changes again.
