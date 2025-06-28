From: "lajp" <lajp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Sat, 28 Jun 2025 12:54:05 +0000
Message-ID: <420749.c3015233190@nixpkgs.nixlore.dev>
In-Reply-To: <420749@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#issuecomment-3015233190
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea to ping @Lurkki14, do you have any comments? An idea would be to wrap libvoikko to have `VOIKKO_DICTIONARY_PATH` pointed to voikko-fi (this can also be done on compile time with `--with-dictionary-path`)
