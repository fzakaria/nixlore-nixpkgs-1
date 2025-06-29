From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: Move optional gems to Gemfile.local
Date: Sun, 29 Jun 2025 01:10:54 +0000
Message-ID: <412665.c3016200556@nixpkgs.nixlore.dev>
In-Reply-To: <412665@nixpkgs.nixlore.dev>
References: <412665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412665#issuecomment-3016200556
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After upgrading (on stable, nixos-25.05), I get the following error:
> 
> ```
> redmine-pre-start[449977]: bundler: failed to load command: rake (/nix/store/gxxavy7lq0zcp90lhbdfxk091q57xkyp-redmine-env-6.0.5/lib/ruby/gems/3.3.0/bin/rake)
> redmine-pre-start[449977]: /nix/store/9jslgkvdkn42hlc52mr25f37jsa5rxga-ruby-3.3.8/lib/ruby/3.3.0/bundler/definition.rb:419:in `ensure_equivalent_gemfile_and_lockfile': Some dependencies were deleted from your gemfile, but the lockfile can't be updated because frozen mode is set (Bundler::ProductionError)
> redmine-pre-start[449977]: You have deleted from the Gemfile:
> redmine-pre-start[449977]: * webrick
> redmine-pre-start[449977]: Run `bundle install` elsewhere and add the updated ../../../ws34cry77kb0hjix1zvbpbj4286mhbw3-gemfile-and-lockfile/Gemfile to version control.
> ```
> 
> Any hint how to resolve it?

I'm afraid no. I'm running this exact setup without any modifications. You could try deleting caches.
