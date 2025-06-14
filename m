From: "Xantibody" <Xantibody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] explex, explex-nf: init at 0.0.3
Date: Sat, 14 Jun 2025 13:19:17 +0000
Message-ID: <416376.c2972760733@nixpkgs.nixlore.dev>
In-Reply-To: <416376@nixpkgs.nixlore.dev>
References: <416376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416376#issuecomment-2972760733
X-GitHub-Login: Xantibody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to remove `with lib;` here?
I checked a few other packages as well, and it seemed to be needed in similar contexts.
Just want to make sure we're not breaking anything unintentionally.
