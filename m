From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluez-no-python: init
Date: Tue, 24 Sep 2024 20:42:10 +0000
Message-ID: <344094.c2372348038@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094#issuecomment-2372348038
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that some of its dependencies already require python, e.g. systemdMinimal.
