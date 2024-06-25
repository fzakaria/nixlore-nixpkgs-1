From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Tue, 25 Jun 2024 18:00:24 +0000
Message-ID: <322202.c2189629675@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#issuecomment-2189629675
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, @eclairevoyant, very much appreciated. Currently I'm a bit confused by the naming—not that there is anything wrong with it per se, could just be my current understanding of nixpkgs best practices.

The help clear this up, @eclairevoyant, could you provide more context or explanation around the motivation to call the "original"/"unmodified" package that offers no "customization" of ssh in got `got-unwrapped` and the one that does `got`?

Is it just because the "new" `got` is a wrapper around the "old" one?
