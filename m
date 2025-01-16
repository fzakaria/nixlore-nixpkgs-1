From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Thu, 16 Jan 2025 08:53:45 +0000
Message-ID: <371840.c2594915208@nixpkgs.nixlore.dev>
In-Reply-To: <371840@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#issuecomment-2594915208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you add the test deps this returns:

This is probably because the tests are not shipped in the Pypi archive.
This is another reason why we prefer to use the GitHub sources if possible.
