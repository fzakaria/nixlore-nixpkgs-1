From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: ipa-client-automount fails with No module named 'SSSDConfig'
Date: Mon, 10 Feb 2025 22:21:15 +0000
Message-ID: <380853.c2649375974@nixpkgs.nixlore.dev>
In-Reply-To: <380853@nixpkgs.nixlore.dev>
References: <380853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380853#issuecomment-2649375974
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyway I'm looking into fixing the SSSDConfig thing, which probably requires building freeipa with the same version of python that was used to build sssd.  sssd is currently using python3.11, but I think it can be bumped to 3.12 with a bit of fiddling.
