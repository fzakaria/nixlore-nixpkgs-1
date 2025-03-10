From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Mon, 10 Mar 2025 13:41:07 +0000
Message-ID: <382050.c2710637279@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2710637279
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does it mean for the upstream to handle their optional requirements? We can't pull in a python project's optional dependency groups reasonably, can we? Without that ability, we have to do the mapping manually. 

If we do it at all, we should do it manually and fully. If we don't, we shouldn't do it partially. Your PR does it partially (and does not address a generalize-able usecase, imo).
