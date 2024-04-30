From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: fix python api feature
Date: Tue, 30 Apr 2024 23:15:44 +0000
Message-ID: <307435.c2087693510@nixpkgs.nixlore.dev>
In-Reply-To: <307435@nixpkgs.nixlore.dev>
References: <307435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307435#issuecomment-2087693510
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I got it :) It wasn't trivial at all...  I built it locally, and I also made sure the python utilities the build produces all work by using a correct python interpreter, besides `usrp_hwd.py` which seems buggy (reported upstream [here](https://github.com/EttusResearch/uhd/issues/744)).

Now I'm testing locally these packages:

```
{uhd,gnuradio{,3_{8,9}}}{,Minimal}
```

Your review @systemofapwne is welcome now again.
