From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Sun, 17 Mar 2024 18:31:35 +0000
Message-ID: <289187.c2002567452@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-2002567452
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not looked into the specific commit that you mentioned, but `rocmPackages_5.rocprofiler` has been failing on up to date master for me.

I have found the files that were missing from the `migraphx` build. I hope that will run through now.
I have opened my PR for reviews now.

Since my PR has some of your changes I wanted to ask if it would be OK for you if I merge some of your changes that way?
