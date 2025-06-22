From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zxcvbn-rs-py: lift Python version restriction, it is now compatible with Python 3.13
Date: Sun, 22 Jun 2025 14:10:11 +0000
Message-ID: <418407.c2994236203@nixpkgs.nixlore.dev>
In-Reply-To: <418407@nixpkgs.nixlore.dev>
References: <418407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418407#issuecomment-2994236203
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next time: commit message should start with `python313Packages` not `pythonPackages`. (`pythonPackages` is for python 2, and non-minor versioned attributed would not be built by ofborg).
