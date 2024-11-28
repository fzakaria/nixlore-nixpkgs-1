From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: 0.62.0 -> 0.65.0
Date: Thu, 28 Nov 2024 01:50:08 +0000
Message-ID: <358832.c2505109698@nixpkgs.nixlore.dev>
In-Reply-To: <358832@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832#issuecomment-2505109698
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue I've had is that even with the WithPlayright version, aider is still asking me to install playwright. There must be some kind of environment variable to set as well.

I think that's because the chromium dep of playwright is missing. See here https://github.com/Aider-AI/aider/blob/62109f4ab18ef58a2b8faf748772da6b526445ad/aider/scrape.py#L25-L37 and here https://playwright.dev/python/docs/browsers#install-system-dependencies
