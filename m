From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust: init at 2.31.2
Date: Wed, 13 Nov 2024 08:06:52 +0000
Message-ID: <334644.c2472758580@nixpkgs.nixlore.dev>
In-Reply-To: <334644@nixpkgs.nixlore.dev>
References: <334644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334644#issuecomment-2472758580
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Huh, that's weird -- the test you are referring to should be disabled, as it is in `disabledTests`. I'm not quite sure how to proceed here, other than disabling the tests all together. :/ How are you building the package?
