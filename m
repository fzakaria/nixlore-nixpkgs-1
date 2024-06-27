From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Thu, 27 Jun 2024 08:38:49 +0000
Message-ID: <316536.c2194117226@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2194117226
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liam-murphy14 I always use nixpkgs-review.

1. Install nixpkgs-review
2. Open a terminal and CD into your nixpkgs local copy
3. Run `nixpkgs-review pr pr-number-here`
4. It will automatically enter a review shell where everything that pr does is available
5. Run a python script in that shell and it will be able to import undetected-chtomedriver

That way is the easiest I can think of
