From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xacro: init at 2.0.13
Date: Thu, 22 May 2025 13:16:44 +0000
Message-ID: <409754.c2901196324@nixpkgs.nixlore.dev>
In-Reply-To: <409754@nixpkgs.nixlore.dev>
References: <409754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409754#issuecomment-2901196324
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as this is a python module and not an application, i'm not sure how to test (import it into a python repl?) 

You already have a pythonImportsCheck for this. If you want to double check that it is working, you can insert a typo in the module name, and you should see a fail
