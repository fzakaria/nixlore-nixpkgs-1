From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.pygments: Fails to build with `attempt to call something which is not a function`
Date: Mon, 16 Jun 2025 17:35:32 +0000
Message-ID: <417286.c2977466511@nixpkgs.nixlore.dev>
In-Reply-To: <417286@nixpkgs.nixlore.dev>
References: <417286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417286#issuecomment-2977466511
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mobotsar It seems that you made typo, you want to use `python313Packages.pygments`, not `python313Package.pygments` (notice the `s` at the end of `python313Packages`) 🙃
