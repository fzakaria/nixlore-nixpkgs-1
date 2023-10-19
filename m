From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.twisted
Date: Thu, 19 Oct 2023 23:53:09 +0000
Message-ID: <261969.c1771855877@nixpkgs.nixlore.dev>
In-Reply-To: <261969@nixpkgs.nixlore.dev>
References: <261969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261969#issuecomment-1771855877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Twisted is using it's own test runner which I don't really know much about. If it is always one or a few tests, please just black list them.
