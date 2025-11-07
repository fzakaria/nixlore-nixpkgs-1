From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitversion: build is defective
Date: Fri, 07 Nov 2025 21:22:27 +0000
Message-ID: <425327.c3505032647@nixpkgs.nixlore.dev>
In-Reply-To: <425327@nixpkgs.nixlore.dev>
References: <425327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425327#issuecomment-3505032647
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitVersion 5.12 Nix build seems to work fine, and I’ve successfully built .NET projects such as [Mutagen-Modding/Spriggit](https://github.com/Mutagen-Modding/Spriggit) depending on it. I was wondering if we should reintroduce it and lock the version to 5.12, or if it’s not aligned with the current policies.
