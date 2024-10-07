From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph* 20241006 update
Date: Mon, 07 Oct 2024 18:26:28 +0000
Message-ID: <346948.c2397604292@nixpkgs.nixlore.dev>
In-Reply-To: <346948@nixpkgs.nixlore.dev>
References: <346948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346948#issuecomment-2397604292
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why it's failing on the CI...

It was a bad hash on `langgraph`. That uncovered a flaky test that I had to disable.
