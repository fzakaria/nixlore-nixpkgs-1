From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving php8XPackages to by-name
Date: Tue, 09 Sep 2025 14:08:32 +0000
Message-ID: <416911.c3270913304@nixpkgs.nixlore.dev>
In-Reply-To: <416911@nixpkgs.nixlore.dev>
References: <416911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416911#issuecomment-3270913304
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this applies to _all_ of them, though?

E.g. in composer people usually add `"php"` itself for the dependencies?

OTOH you have a point here, yes. One glaring example is phpunit which is tightly coupled to the PHP version used in the project, right?

Maybe the correct approach is to split packages & extensions after all? That way we (i.e. the PHP team) could retain ownership over all extensions (which is probably reasonable given the tight integration with the interpreter itself), but drop ownership over all the applications?
