From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sun, 24 Nov 2024 02:01:02 +0000
Message-ID: <324183.c2495750686@nixpkgs.nixlore.dev>
In-Reply-To: <324183@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#issuecomment-2495750686
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's an upstream issue. It seems to only occur when the program prints the usage text. If you actually run it successfully on some proper input (i.e. actually scan some files) it doesn't screw up the terminal cursor.
