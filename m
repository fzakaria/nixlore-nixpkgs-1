From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Thu, 02 May 2024 08:24:29 +0000
Message-ID: <302570.c2089885513@nixpkgs.nixlore.dev>
In-Reply-To: <302570@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#issuecomment-2089885513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would `programs.jotta-cli` be a better fit than `services.jotta-cli`, since this both runs a service and installs a package?

Since it runs a daemon, services it probably more correct but it does not matter that much. programs is mostly used for desktop applications requiring services or clis being executed or similar things.

> @SuperSandro2000 Requested changes have been addressed, could you mark as resolved?

There is no urge to do that. Any reviewer can just dismiss it and marked it as solved.
