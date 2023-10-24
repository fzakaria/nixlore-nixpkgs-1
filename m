From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plantuml-server service failing to start
Date: Tue, 24 Oct 2023 09:58:03 +0000
Message-ID: <262893.c1776896636@nixpkgs.nixlore.dev>
In-Reply-To: <262893@nixpkgs.nixlore.dev>
References: <262893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262893#issuecomment-1776896636
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be interesting to see what they come back with, but a quick glance over the migration guide
https://eclipse.dev/jetty/documentation/jetty-12/programming-guide/index.html#pg-migration-11-to-12
and especially
https://eclipse.dev/jetty/documentation/jetty-12/programming-guide/index.html#pg-migration-11-to-12-api-changes

looks like a bunch of breaking changes (though that term isn't explicitly used that I see).

My guess is that unless they come back with a new release to adapt to these changes, we need to look at making it depend on 11, and perhaps allowing concurrent different versions of jetty as separate packages?
