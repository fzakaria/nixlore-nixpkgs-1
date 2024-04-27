From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong date in `crystal --version`
Date: Sat, 27 Apr 2024 10:33:13 +0000
Message-ID: <306765.c2080445844@nixpkgs.nixlore.dev>
In-Reply-To: <306765@nixpkgs.nixlore.dev>
References: <306765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306765#issuecomment-2080445844
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `SOURCE_DATE_EPOCH` is unset while building the Crystal package, no date will be shown. So this looks like an easy improvement.

If that is indeed the case for this specific package, explicitly unsetting `SOURCE_DATE_EPOCH` would be fine IMO.
