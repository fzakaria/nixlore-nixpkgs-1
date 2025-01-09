From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: update-source-version option to update SOURCE_DATE_EPOCH
Date: Thu, 09 Jan 2025 14:42:08 +0000
Message-ID: <358569.c2580430943@nixpkgs.nixlore.dev>
In-Reply-To: <358569@nixpkgs.nixlore.dev>
References: <358569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358569#issuecomment-2580430943
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not reviewing this sooner.

Would not separate invocation with `--ignore-same-hash --version-key=SOURCE_DATE_EPOCH` be sufficient?

This is quite niche and generally, I would like the trim the arguments down a bit in favour of more generic ones.
