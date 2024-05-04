From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: update script is failing
Date: Sat, 04 May 2024 13:58:30 +0000
Message-ID: <308061.c2094210604@nixpkgs.nixlore.dev>
In-Reply-To: <308061@nixpkgs.nixlore.dev>
References: <308061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308061#issuecomment-2094210604
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it.

Yesterday I was going to update K3s manually: #308818

Doing a manual update of K3s is helpful in validating the current update process for update script.

The go compiler version patch no longer cleanly merges and needs adaptation.

As go compiler check only happens at runtime. Builds won't fail but tests will.

Even if update script was flawless atm, the update would fail until the patch is fixed.

I did not finish the PR because I was/am in a bad position energy-time-availability wise. So my plan was to continue at another moment.
