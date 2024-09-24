From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Tue, 24 Sep 2024 08:54:27 +0000
Message-ID: <343001.c2370671897@nixpkgs.nixlore.dev>
In-Reply-To: <343001@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#issuecomment-2370671897
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa We just run `go test` and do some test.  It is seemed that they actually do the same thing. Because the test data for the executables are at `pkgs/event_processor/testdata`. `-linkmode=externel` will fix build of `go test` according to https://github.com/golang/go/issues/44695.
