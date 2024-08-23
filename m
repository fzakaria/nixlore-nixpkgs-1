From: "lutzberger" <lutzberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Fri, 23 Aug 2024 08:00:52 +0000
Message-ID: <327902.c2306519758@nixpkgs.nixlore.dev>
In-Reply-To: <327902@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#issuecomment-2306519758
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears to be a dynamic link library that can be used by gtest, but it contains the gtest header itself. Maybe we should use the gtest header in nixpkgs instead, so that it works with our gtest.

It is a currently a static library.
