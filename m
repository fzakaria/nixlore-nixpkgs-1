From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.beancount: 2.3.6 -> 3.0.0
Date: Mon, 01 Jul 2024 11:07:44 +0000
Message-ID: <320696.c2199859288@nixpkgs.nixlore.dev>
In-Reply-To: <320696@nixpkgs.nixlore.dev>
References: <320696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320696#issuecomment-2199859288
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at the Fava GitHub repository and couldn't find any plans for when support for Beancount v3 will be implemented or released. Therefore, I believe it doesn't make sense to delay the update until Fava makes a new release.

Additionally, the update to Beancount v3 in this pull request is not functioning correctly because some Python dependencies are missing. I'll open a pull request with the necessary changes when I have some time to spare.
