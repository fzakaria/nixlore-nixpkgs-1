From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add explicit bigdecimal dependency
Date: Fri, 20 Sep 2024 01:18:09 +0000
Message-ID: <341721.c2362520872@nixpkgs.nixlore.dev>
In-Reply-To: <341721@nixpkgs.nixlore.dev>
References: <341721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341721#issuecomment-2362520872
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume it's generally preferable to maintain buildability of older packages against newer versions of nixpkgs regardless, but am I right that this is an issue that would ideally be fixed upstream and deserves a PR against the timetrap repo's gemspec?

Maybe?  Honestly, I only learned enough about the ruby packaging ecosystem to figure out how to package this app, nothing more.  :)

There is [a `Gemfile` in their repo](https://github.com/samg/timetrap/blob/master/Gemfile), but its contents are not the same as what's in this derivation's `Gemfile` (2nd line is `gemspec` upstream but `gem 'timetrap'` here).
