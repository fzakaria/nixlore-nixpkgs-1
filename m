From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Sun, 18 May 2025 08:44:00 +0000
Message-ID: <408290.c2888861620@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#issuecomment-2888861620
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> Please use versionCheckHook instead of a custom phase for checking the version.

Would prefer it as well, but not possible because of upstream bug (does not respond to --version w/o HOME env var.)
Is there is way to set HOME var within versionCheckHook env?
