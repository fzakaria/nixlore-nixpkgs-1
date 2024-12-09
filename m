From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package openstackclient-full should include pysocks
Date: Mon, 09 Dec 2024 17:29:02 +0000
Message-ID: <363644.c2528819667@nixpkgs.nixlore.dev>
In-Reply-To: <363644@nixpkgs.nixlore.dev>
References: <363644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363644#issuecomment-2528819667
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see.  Does that affect how the library is defined?  Is that why my overlay isn't working, because I should be doing that overlay against the requests package instead of the openstackclient-full package?
