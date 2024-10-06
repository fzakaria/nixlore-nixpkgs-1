From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Exegol update 4.3.1 to 4.3.8
Date: Sun, 06 Oct 2024 23:11:32 +0000
Message-ID: <345103.c2395624375@nixpkgs.nixlore.dev>
In-Reply-To: <345103@nixpkgs.nixlore.dev>
References: <345103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345103#issuecomment-2395624375
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charB66 thanks for the PR however, the commits aren't right, there are commits on other package such as `vale`, you should have only commits on `exegol` :

- One for the update version
- One for the maintainer addition

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add \<handle\>. Add the commit before those making changes to the package or module.

See for more details on commits conventions https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?preview=1#commit-conventions

I suggest you rebase your PR, squash the two maintainers commits and rewords them accordingly.
