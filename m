From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Fri, 09 May 2025 10:57:24 +0000
Message-ID: <392710.c2866116175@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2866116175
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I think we're waiting for Immich to migrate before merging. However, considering what I wrote in my previous comment (https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2796540534), upgrading this to 0.3.0 would not be easy and would require extensive patching afaik (EDIT: it seems like the aforementioned changes will be in Rust 1.87, so if Immich doesn't upgrade in the next month or two it should be fine).

There have also been talks about handling dependencies between extensions (https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010452374), but I've unfortunately not had much time to look into this

EDIT: I also realized I haven't updated this PR after https://github.com/NixOS/nixpkgs/pull/394089 has been merged, so I'll do that
