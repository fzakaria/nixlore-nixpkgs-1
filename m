From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Mon, 06 Oct 2025 22:27:00 +0000
Message-ID: <266880.c3374475924@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#issuecomment-3374475924
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan  because there is a new dependency in `2.0.1`... i decided to first commit it so you could review it better. the new `wrapProgram` is not ideal, but i see no alternative way currently.

I will squash it if you confirm the changes. And then we can merge them.
