From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 01 Apr 2024 13:56:09 +0000
Message-ID: <296679.c2029798819@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2029798819
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would go with `environment` rather than `settings` since it's consistent with the naming of `environmentFile`, and it makes it obvious that it's referring to environment variables rather than the YAML format.

We should also ensure that the error message produced if `configFile` is not set or does not exist is as clear as possible about how to proceed.
