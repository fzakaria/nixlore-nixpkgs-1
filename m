From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sat, 04 Jan 2025 17:55:54 +0000
Message-ID: <341421.c2571368634@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2571368634
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your use-case for the pg_config view / function?

@wolfgangwalther previously anonymizer extension added with `postgresql_15.withPackages` worked because pg_config were returning correct sharedir https://gitlab.com/dalibo/postgresql_anonymizer/-/blob/1.3.2/anon.sql#L917-919

I can probably fix my usecase passing sharedir into the script.
Not sure how widespread pg_config() usage,  github search shows 800+ matches for  https://github.com/search?q=%2Fselect.*pg_config%2F&type=code
