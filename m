From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roboto-flex: init at 3.200
Date: Sun, 10 Nov 2024 12:29:51 +0000
Message-ID: <353851.c2466716348@nixpkgs.nixlore.dev>
In-Reply-To: <353851@nixpkgs.nixlore.dev>
References: <353851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353851#issuecomment-2466716348
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there are other packages in nixpkgs that uses `roboto`, and the font family name has changed from `Roboto` to `Roboto Flex`, maybe it is better to not remove the `roboto` package for now, and just add `roboto-flex`.

Then let the maintainers of the packages depending on `roboto` to find out how to migrate their packages to `roboto-flex`.
