From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Fri, 02 May 2025 15:53:15 +0000
Message-ID: <327982.c2847566449@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2847566449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A data point:

[Firefox 138.0](https://www.mozilla.org/en-US/firefox/138.0/releasenotes/) was released on 2025-04-29. The [security advisory](https://www.mozilla.org/en-US/security/advisories/mfsa2025-28/) has two juicy vulnerabilities affecting Linux.

Zen was updated to [138.0](https://github.com/zen-browser/desktop/commit/be54733b13105af8aaf3f64ee74d6f473a6a4326) on that same day, but the version was not released. Instead, we now have a bump to [138.0.1](https://github.com/zen-browser/desktop/commit/16c2ff844945ce8036fc087b80f850aed1d57c33) from yesterday and still no release.

Part of the issue is that there is just a [single person](https://github.com/zen-browser/desktop/graphs/contributors) chipping away at this project, and this is a large code base.

The decision to include or exclude software with large attack surfaces is rarely easy and once we accept something removing it becomes even harder than the initial decision to accept it.
