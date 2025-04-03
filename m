From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kas: No such file or directory: 'git'
Date: Thu, 03 Apr 2025 07:35:16 +0000
Message-ID: <383907.c2774746974@nixpkgs.nixlore.dev>
In-Reply-To: <383907@nixpkgs.nixlore.dev>
References: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907#issuecomment-2774746974
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason it is packaged here is to be easily available for usage in nix-environment. I wouldn't expect kas to work outside such an environment.
