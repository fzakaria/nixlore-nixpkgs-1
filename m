From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 13:52:48 +0000
Message-ID: <293730.r1934234506@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#pullrequestreview-1934234506
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging it! This is far more advanced than what I am capable of reviewing, but I hope by leaving a comment, I can encourage someone more qualified to take a look as well.

Question: why do we need to isolate `wechat-uos-env` into a separate derivation? What happens if we keep it within `wechat`?
