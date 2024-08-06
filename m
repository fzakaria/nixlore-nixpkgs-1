From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.11.1 -> 1.12.0
Date: Tue, 06 Aug 2024 00:24:39 +0000
Message-ID: <330788.c2270142265@nixpkgs.nixlore.dev>
In-Reply-To: <330788@nixpkgs.nixlore.dev>
References: <330788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330788#issuecomment-2270142265
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you need to manually kick the bot to update to 1.12.1 ?

The bot fetches updates from a few different places, in this case from repology:

> This update was made based on information from https://repology.org/project/rbw/versions.

Unfortunately it seems that after it opened this PR the repology fetcher started hitting a rate limit so as far as the bot is concerned there isn't a newer version.
