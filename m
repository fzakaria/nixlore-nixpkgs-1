From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 20:11:08 +0000
Message-ID: <298757.r1981003813@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#pullrequestreview-1981003813
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for this pull request and for having the courage to restructure stuff. I came across your PR while searching for existing work to update `check_systemd`.

Your commit-by-commit breakdown was especially helpful in understanding your thought process. Thank you again for your hard work!

I left a few comments where I thought changes were needed, mostly related to an incorrectly converted license.

I only built check_systemd, as it was the check plugin I was looking for, and it worked as expected.

To keep things simple, I would advise against bumping packages any further, unless the upstream has been locked, as I commented.
