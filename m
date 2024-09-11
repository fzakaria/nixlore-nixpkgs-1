From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bundlerEnv:_can=E2=80=99t_use_more_than_one_gem_from_the_sa?= =?utf-8?q?me_Git_repo?=
Date: Wed, 11 Sep 2024 19:54:40 +0000
Message-ID: <339783.c2344584781@nixpkgs.nixlore.dev>
In-Reply-To: <339783@nixpkgs.nixlore.dev>
References: <339783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339783#issuecomment-2344584781
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although Bundler itself (not when using nixpkgs `bundlerEnv`) does issue a warning when running that conflicting script:
```console
$ bundle exec console
The `console` executable in the `taskinator` gem is being loaded, but it's also present in other gems (plagiarism-checker, rocketchat).
If you meant to run the executable for another gem, make sure you use a project specific binstub (`bundle binstub <gem_name>`).
If you plan to use multiple conflicting executables, generate binstubs for them and disambiguate their names.
[1] pry(main)> 
```
