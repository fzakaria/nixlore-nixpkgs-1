From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailrise: init at 1.4.0
Date: Fri, 31 Jan 2025 22:38:50 +0000
Message-ID: <378359.r2587998443@nixpkgs.nixlore.dev>
In-Reply-To: <378359@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359#pullrequestreview-2587998443
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need format file. You can get related usage from https://github.com/NixOS/nixfmt. Leave appropriate blank lines in the file to aid reading. If you want to maintain the package, you can add yourself to the package's meta.maintainers property and maintainers/maintainer-list.nix file
