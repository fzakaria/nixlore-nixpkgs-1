From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 24.06.3 -> 24.11
Date: Sat, 07 Dec 2024 00:10:47 +0000
Message-ID: <361951.c2524681110@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951#issuecomment-2524681110
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird cause it passes on my computer which is x86_64-linux too.
```
test deckconfig::update::test::should_increase_remaining_learning_steps_if_unpassed_learning_step_added ... ok
test dbcheck::test::tags ... ok
test deckconfig::update::test::should_increase_remaining_relearning_steps_if_unpassed_relearning_step_added ... ok
test deckconfig::update::test::should_keep_at_least_one_remaining_learning_step ... ok
test dbcheck::test::note_fields ... ok
test dbcheck::test::note_card_link ... ok
```
I also enabled the tests that were disabled for being flaky like you said and those pass too.
