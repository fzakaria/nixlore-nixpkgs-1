From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Fri, 08 Aug 2025 16:07:53 +0000
Message-ID: <412971.c3168437897@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#issuecomment-3168437897
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still haven't go a response, but they have changed their wording in the FAQ:

> We're fully committed to open-source. We’ll keep the open-source parts of the PyCharm codebase on GitHub up to date and open for everyone, and update them regularly. To make it easier for the community, we will provide GitHub Actions so anyone can build their own version from the source code. These builds will include only the open-source parts, just like the original PyCharm Community Edition.

I read this as there being no longer a PyCharm Community Edition directly, but "just" the ability to build what was previously included in PyCharm Community Edition yourself. I'm still not sure if the Python plugin that is the base for this is the same across PyCharm and the OSS code, but I think so.

My suggestion would be to still proceed as suggested in the PR description. `pycharm-bin` would provide "PyCharm", which can either be used for free or with a license and then offers different functionality (like RustRover) and `pycharm-src` which provides ONLY the functionality of the former PyCharm Community, but is built from source. `pycharm` would then always alias to `pycharm-bin`.

Does that sound good? Then I would fixup this PR.
