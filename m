From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.incus (Version 6.1) -- Stopped virtual machines show 'ERROR'
Date: Fri, 31 May 2024 15:29:31 +0000
Message-ID: <311525.c2142505347@nixpkgs.nixlore.dev>
In-Reply-To: <311525@nixpkgs.nixlore.dev>
References: <311525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311525#issuecomment-2142505347
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incus 6.2 is now available as of 10 hours ago, so this should be taken care of easily now.

With that said, one thing I can think of which could be problematic is if 6.1 is the version frozen into NixOS 24.05 as "pkgs.incus" as it is now. I think it would be much better to have it be a version without a big bug.
