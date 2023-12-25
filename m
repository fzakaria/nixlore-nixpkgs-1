From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Mon, 25 Dec 2023 22:00:08 +0000
Message-ID: <275638.c1869130234@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1869130234
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should be building on Darwin too

Nope, it does not. Quoting @lilyinstarlight from over on matrix: 
> nixpkgs bambu studio does not eval on darwin and definitely does not build

I don't have any darwin machines to investigate this furthe and would suggest that if someone on darwin is interested in running this, it could be a separate PR with a fix.
