From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: exim 4.96.2, libspf2 (security)
Date: Mon, 16 Oct 2023 14:48:23 +0000
Message-ID: <261274.c1764648895@nixpkgs.nixlore.dev>
In-Reply-To: <261274@nixpkgs.nixlore.dev>
References: <261274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261274#issuecomment-1764648895
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the report also concerns libspf2.
(For some reason, it has been filed against Exim instead...)

> ZDI-23-1472 | ZDI-CAN-17578 | CVE-2023-42118 | Exim Bug 3032
> ------------------------------------------------------------
> Subject:    libspf2 Integer Underflow
> CVSS Score: 7.5
> Mitigation: Do not use the `spf` condition in your ACL
> Subsystem:  spf
> Remark:     This CVE should be filed against libspf2.
>             See: https://github.com/shevek/libspf2/issues/45

The patch(es) should probably be cherry-picked as well onto
helsinki-systems/libspf2 (the fork that we're using).
