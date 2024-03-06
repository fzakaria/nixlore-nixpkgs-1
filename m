From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Wed, 06 Mar 2024 09:52:52 +0000
Message-ID: <293083.c1980484737@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1980484737
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The easiest way to fix this I guess is to just push Vesktop 1.5.0 to 23.11?

We decided against this, as it would be a breaking change (new data directory location and binary name)
https://github.com/NixOS/nixpkgs/pull/281669
