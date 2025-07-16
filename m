From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 6.0.5 -> 6.0.6
Date: Wed, 16 Jul 2025 19:06:02 +0000
Message-ID: <424253.c3079939884@nixpkgs.nixlore.dev>
In-Reply-To: <424253@nixpkgs.nixlore.dev>
References: <424253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424253#issuecomment-3079939884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Redmine only supports specific Ruby versions. So in order to not get any surprises because the pointer of the Ruby package gets changed to something unsupported, pin Redmine to the latest supported version (3.3).

I'm not 100% sure about this. Don't we normally only pin when the default doesn't work? Aka I would expect to pin ruby 3.3, when the default attribute has advanced, but not before. Who knows.. maybe by then, redmine will support the new version, too?
