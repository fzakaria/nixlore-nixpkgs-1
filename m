From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Tue, 31 Dec 2024 13:07:48 +0000
Message-ID: <369631.r2526452226@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#pullrequestreview-2526452226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you!

- The changes to bcrypt look fine
- The changes to contourpy need work, they break the test suite and Python 3.13 support
- For the home-assistant-chip-wheels changes I'd like @symphorien to also take a look

All changes except for chip-wheels need to pass through staging, because they're too stronk.
