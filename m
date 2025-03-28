From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ausweiskopie: init at 0.1.5
Date: Fri, 28 Mar 2025 12:46:27 +0000
Message-ID: <392493.c2761270842@nixpkgs.nixlore.dev>
In-Reply-To: <392493@nixpkgs.nixlore.dev>
References: <392493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392493#issuecomment-2761270842
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running tests is sadly not possible. The content of the `tests/` folder appear to just be python scripts that run various demos. There is no upstream documentation about any of them.
All of the ones I've tried do require a display. Thus they do fail to run in the build environment anyways.
