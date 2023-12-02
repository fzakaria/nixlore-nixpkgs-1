From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Temporary disable qtile-extras' strava widget tests
Date: Sat, 02 Dec 2023 23:09:16 +0000
Message-ID: <271753.c1837276306@nixpkgs.nixlore.dev>
In-Reply-To: <271753@nixpkgs.nixlore.dev>
References: <271753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271753#issuecomment-1837276306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package looks broken. it has disabled tests that cause assertion errors and disabling more tests does not seem like the proper way to move forward. an issue should be filed upstream about this current strava error.

though... stravalib is listed as just requirements for the checkPhase, but grepping over the source it seems to be a runtime requirement. none of the dependencies seem to be listed in the source either.

idk -- maybe just submitting an issue upstream and disabling is the best thing to do.
