From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Mon, 08 Jan 2024 18:47:39 +0000
Message-ID: <278676.c1881638892@nixpkgs.nixlore.dev>
In-Reply-To: <278676@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#issuecomment-1881638892
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `adtool' is a client only, in order for someone to exploit any issues in this version of openldap, you would need to control a server that can send malicious content to `adtool', so the risk seems extremely limited IMHO.

That being said, there might be CVEs applicable to this version- I admittedly haven’t checked. So we could obviously tag this accordingly if there are any. *but*, even if there is, I don’t plan on reviewing the entire adtool code base to see if it actually uses the vulnerable parts or not.

I fully understand where you are coming from, I just thing the risk is absolutely manageable given this version being restricted to `adtool' only *and* adtool being a client only.

Thoughts?
