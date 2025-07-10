From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.80.113 -> 1.80.115
Date: Thu, 10 Jul 2025 18:15:30 +0000
Message-ID: <422895.c3058455175@nixpkgs.nixlore.dev>
In-Reply-To: <422895@nixpkgs.nixlore.dev>
References: <422895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422895#issuecomment-3058455175
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You(whoever of the brave people here) should do something like it is done for zed-editor to get fast updates, maybe even change it to run more than once a day if necessary. [niklaskorz/nixpkgs-upkeep](https://github.com/niklaskorz/nixpkgs-upkeep?rgh-link-date=2025-07-10T07%3A21%3A52Z)

No, this does not solve the underlying issue.

Maintainers are responsible to maintain their stuff. Automation can help with that, but in the past there has been an overreliance on such for security critical packages like browsers countless times. Maintainers of those packages specifically need to keep on releases and act in a timely manner. We've seen automation silently break for months, maintainers being unaware, skipping critical releases again and again, missing backports and much more.

Also note that the responsibilities of a package maintainer go beyond just pull requests.

See #415695 for a discussion on this.
