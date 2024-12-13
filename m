From: "ulinja" <ulinja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobatmon: init at 0.4.0
Date: Fri, 13 Dec 2024 22:35:09 +0000
Message-ID: <364726.c2542496400@nixpkgs.nixlore.dev>
In-Reply-To: <364726@nixpkgs.nixlore.dev>
References: <364726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364726#issuecomment-2542496400
X-GitHub-Login: ulinja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aucub thank your for the review, I've commited your proposed changes:
- replace `rev` attribute in favor of `tag` for version number
- reword `meta.description` to align with contribution guidelines

as well as bumping the package version from 0.3.0 to the latest 0.4.0 and squashing the commits for these changes.
