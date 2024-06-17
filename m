From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Mon, 17 Jun 2024 07:38:19 +0000
Message-ID: <315015.c2172522321@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2172522321
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'm happy with something like `disabledTests = [ "test_parse_incomplete_error" "test_parse_error" "test_parse_error_when_evaluating" ];`, along with a link to the rpy2 issue. Thanks!

Edit: ofBorg is happy.
