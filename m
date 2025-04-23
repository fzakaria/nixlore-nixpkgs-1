From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Wed, 23 Apr 2025 11:37:41 +0000
Message-ID: <397658.c2823996040@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2823996040
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dlopen error due to FMPy extracting FMU under `/tmp` which is mounted noexec on my system. Setting `TMPDIR=~/tmp` resolves this. I don't think this is a nixpkgs issue?
