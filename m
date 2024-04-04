From: "ErinaInit" <ErinaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11docker not operational
Date: Thu, 04 Apr 2024 08:39:27 +0000
Message-ID: <301480.c2036549146@nixpkgs.nixlore.dev>
In-Reply-To: <301480@nixpkgs.nixlore.dev>
References: <301480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301480#issuecomment-2036549146
X-GitHub-Login: ErinaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding jq solves the problem of not parsing json

It displays a grey window and then throws the error that says that `Did not receive PID of PID1 in container.`
