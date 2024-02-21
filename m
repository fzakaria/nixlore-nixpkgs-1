From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.54.0 -> 0.65.2
Date: Wed, 21 Feb 2024 09:01:00 +0000
Message-ID: <287998.c1956180044@nixpkgs.nixlore.dev>
In-Reply-To: <287998@nixpkgs.nixlore.dev>
References: <287998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287998#issuecomment-1956180044
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@contrun It seems like commit https://github.com/NixOS/nixpkgs/commit/8121f3559a98259a8e767dedf4eaf3939442c54d added `mainProgram` as well.
I'll rebase the PR in a few minutes, it should work after that.

The PR you mention tries to upgrade to a version that requires Go 1.21.7, which is still in staging iirc.
