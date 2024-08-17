From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urlwatch missing beautifulsoup dependency
Date: Sat, 17 Aug 2024 06:26:12 +0000
Message-ID: <335187.c2294685681@nixpkgs.nixlore.dev>
In-Reply-To: <335187@nixpkgs.nixlore.dev>
References: <335187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335187#issuecomment-2294685681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we really install all [optional dependencies](https://github.com/thp/urlwatch/blob/master/docs/source/dependencies.rst#optional-packages) by default? You can easily add them using `overridePythonAttrs`.
