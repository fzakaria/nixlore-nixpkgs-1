From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: update default to OTP 27
Date: Sun, 05 Jan 2025 14:53:01 +0000
Message-ID: <368120.c2571652507@nixpkgs.nixlore.dev>
In-Reply-To: <368120@nixpkgs.nixlore.dev>
References: <368120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368120#issuecomment-2571652507
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, sorry about that. Looks like ejabberd has been updated since this was merged so that may have fixed OTP 27 support.

I also added version-specific top-level beam package sets which would be better to use if this needs to be pinned. e.g. `beam26Packages` and then the ejabberd package could get erlang from there.
