From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 6.0.5 -> 6.0.6
Date: Wed, 16 Jul 2025 19:33:28 +0000
Message-ID: <424253.c3080018274@nixpkgs.nixlore.dev>
In-Reply-To: <424253@nixpkgs.nixlore.dev>
References: <424253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424253#issuecomment-3080018274
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The supported versions are documented in the [installation guide](https://www.redmine.org/projects/redmine/wiki/RedmineInstall) and I would like to stick to the recommendations. AFAICT, Redmine only adds new Ruby versions when the major version number gets increased.

> Aka I would expect to pin ruby 3.3, when the default attribute has advanced, but not before. Who knows.. maybe by then, redmine will support the new version, too?

That's exactly my point. I don't want to rely on maybes and probabilities. I'm intending to pin the Ruby version in order to prevent problems when the default attribute changes. Nixpkgs has multiple Ruby versions anyway. I believe the developers have a good understanding about their application and it's not our job to overrule that, or at least I don't see a reason to do so.
