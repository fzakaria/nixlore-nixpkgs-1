From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Thu, 17 Oct 2024 13:20:25 +0000
Message-ID: <273238.c2419532844@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-2419532844
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any update on this?

I'm currently not working on this :(.

To get it merged, there is work:
- .. which can be done with effort: update hs-socks on hackage
- .. where it's unknown whether it can be driven to completion: upstream original work from simplex-chat forks of direct-sqlcipher, sqlcipher-simple and aeson to hackage. I.e, not only is this effort, but also a question of whether these packages will accept the changes.

@Layer-09 If you just want to run the app, it might be easier to cherry-pick commits from this PR a build it locally.
