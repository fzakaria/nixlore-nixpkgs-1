From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 00:10:18 +0000
Message-ID: <275730.r1825804251@nixpkgs.nixlore.dev>
In-Reply-To: <275730@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#pullrequestreview-1825804251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How so? Do you want to test if the binary can run or the service works?

Yes, a simple "does the service start and listen on the proper port" is a decent test. You don't have to perform a full test of all possible functionality, that job is for the upstream to ensure is working.
