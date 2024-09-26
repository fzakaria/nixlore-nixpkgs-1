From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Thu, 26 Sep 2024 10:01:42 +0000
Message-ID: <344015.c2376502866@nixpkgs.nixlore.dev>
In-Reply-To: <344015@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#issuecomment-2376502866
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wattmto thxx, just rebased
tho I need to "fix" the updateScript bc as of now `gitUpdater` is incapable of recognizing to update the `ghVersion` var and fails
this can be solved using `Beta` (allowing uppercase in the version) instead of trying to force it lowercase
any guidance?

EDIT: the build is broken right now as the fetcher has been switched from zip to github
