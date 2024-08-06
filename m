From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Tue, 06 Aug 2024 15:43:13 +0000
Message-ID: <330747.c2271601423@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2271601423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `propagatedBuildInputs` should be renamed `dependencies`
> 
> Why?

Because that's what Python packages should use nowadays. See the Python section of the documentation.
