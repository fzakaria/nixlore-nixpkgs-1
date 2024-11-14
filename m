From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dbus-next: skip flaky test
Date: Thu, 14 Nov 2024 11:53:13 +0000
Message-ID: <355880.c2476156687@nixpkgs.nixlore.dev>
In-Reply-To: <355880@nixpkgs.nixlore.dev>
References: <355880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355880#issuecomment-2476156687
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the tests are just horrendously flaky, restarting it a bunch made it build again. Let's just skip the test.
