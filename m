From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 14:44:49 +0000
Message-ID: <327902.r2186032074@nixpkgs.nixlore.dev>
In-Reply-To: <327902@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#pullrequestreview-2186032074
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be a dynamic link library that can be used by gtest, but it contains the gtest header itself. Maybe we should use the gtest header in nixpkgs instead, so that it works with our gtest.
