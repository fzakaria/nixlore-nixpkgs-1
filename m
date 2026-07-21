From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 21 Jul 2026 16:45:29 +0000
Message-ID: <405918.c5036641574@nixpkgs.nixlore.dev>
In-Reply-To: <405918@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#issuecomment-5036641574
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I keep having with the tests is they hang because I don't know how to cleanup the server properly on darwin. I hope the test is fixed because I simplified it, but I can't test it myself and the CI never runs.
