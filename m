From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: 0.3.7 -> 0.3.8
Date: Thu, 11 Jul 2024 21:35:08 +0000
Message-ID: <326337.c2223977536@nixpkgs.nixlore.dev>
In-Reply-To: <326337@nixpkgs.nixlore.dev>
References: <326337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326337#issuecomment-2223977536
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that fixing #326348 would be a better idea than downgrading python. Since tensorflow is only used for ctranslate2 tests, simply disabling them would fix the issue.

How would you suggest to tackle this? Remove the dependency to tensorflow or delete specific tests... or something else?
