From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.{webassets, flask-assets}: remove nose; modernize
Date: Mon, 14 Oct 2024 21:02:07 +0000
Message-ID: <348621.c2412339073@nixpkgs.nixlore.dev>
In-Reply-To: <348621@nixpkgs.nixlore.dev>
References: <348621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348621#issuecomment-2412339073
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting some build errors, trying to isolate the issue now.

Edit: Fixed some `dukpy` test errors. Investigating some `flask-mail` test errors, which is weird because I don't think it's got a dependency on anything here that's been changed.
