From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Tue, 23 Dec 2025 16:05:15 +0000
Message-ID: <417589.c3687161869@nixpkgs.nixlore.dev>
In-Reply-To: <417589@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#issuecomment-3687161869
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you cannot trivially do an import check on a cpp library, while this package doesn't run any tests. Nobody knows it would work or not, until downstream consumers build against it.

I added a checkphase that runs the unit tests, with some inspiration from how zstd does it. Would that suffice?
