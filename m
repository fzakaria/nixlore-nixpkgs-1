From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airbyte: init at 0.50.50
Date: Tue, 23 Jan 2024 15:08:19 +0000
Message-ID: <282806.c1906250149@nixpkgs.nixlore.dev>
In-Reply-To: <282806@nixpkgs.nixlore.dev>
References: <282806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282806#issuecomment-1906250149
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :)

Can you please check with the [Contribution guide for nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)?
- `version` should start with a number
- the commit message should have the form "pkg-name: init at version"
- `meta.description` should not end in a period

I think it's quite odd to pull those files from `airbytehq/airbyte-platform` one by one using `fetchurl`. I guess the idea is not having to check out [`airbytehq/airbyte-platform`](https://github.com/airbytehq/airbyte-platform)? I'm not sure about this :thinking:, I hope someone with more experience comes along :)
