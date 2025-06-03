From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Tue, 03 Jun 2025 20:12:51 +0000
Message-ID: <288443.c2937043192@nixpkgs.nixlore.dev>
In-Reply-To: <288443@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#issuecomment-2937043192
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JManch Happy to merge this, once the conflict with all-tests is removed (i.e. rebased).

(nit: You both, alias some functions from lib at the beginning of the file as well as using a fully qualified name for others (i.e. `lib.last`). I think it would be nice to have it consistent per file at least. :))
