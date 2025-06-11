From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 11:50:06 +0000
Message-ID: <415695.c2962380115@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962380115
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately:

> Obviously we can just get rid of the unmaintained browsers, but that isn't a good solution without upsetting its existing users.

The only way to avoid that upset is to fix the problem at the root by ensuring that security‐critical packages have adequate maintenance, which requires individual knowledge of and interest in the relevant package to work effectively. Otherwise we’re just postponing the inevitable. The worst possible outcome would be users upset to find their system exploited because a security fix never found its way from one of the big browser projects to the fork running on their system, and we papered over the issues so that they never became aware this was even a risk they were exposed to.
