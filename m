From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Sat, 07 Jun 2025 19:27:30 +0000
Message-ID: <413997.c2952917616@nixpkgs.nixlore.dev>
In-Reply-To: <413997@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#issuecomment-2952917616
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input — we agree that using the master branch makes sense in this context.

However, we'd like to clarify that both the version and the Git hash should be automatically derived using the existing version bumping mechanism. This ensures that the fetcher can detect upstream changes and trigger updates to the package accordingly. Automating this process avoids manual tracking and helps maintain consistency with the update flow used across nixpkgs.

Let us know if you have any concerns or suggestions.
