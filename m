From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2023.11.3 -> 2023.12.0
Date: Thu, 07 Dec 2023 16:39:26 +0000
Message-ID: <272576.c1845673138@nixpkgs.nixlore.dev>
In-Reply-To: <272576@nixpkgs.nixlore.dev>
References: <272576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272576#issuecomment-1845673138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can get rid of the implicit matter dependency with a32aac1ecb6d, but that again breaks tests on home-assistant core.

As it is, home-assistant would now require allowing insecure packages to build, which would prevent it from being cached. Not an accceptable outcome.
