From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Fri, 25 Oct 2024 09:58:04 +0000
Message-ID: <307731.c2437379463@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2437379463
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in, that test worked in systemd <255 (nixos 24.05), and with systemd >= 255 and dbus-broker, but it is broken in the current state (with systemd >=255 and the non-broker dbus)

Oct 25, 2024 11:14:03 AM K900 ***@***.***>:

>
> As in, that test only works on broker? I think we can try switching back for 25.05, if we also switch to stc-ng which doesn't have the migration problems.
>
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2437291385], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZMG2P4GVCEMP23MQKTZ5IDVRAVCNFSM6AAAAABQS2WF46VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIMZXGI4TCMZYGU].
> You are receiving this because you commented.
> [Tracking image][https://github.com/notifications/beacon/AURNSZI5H2PVUFAZGCGXDJLZ5IDVRA5CNFSM6AAAAABQS2WF46WGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTURIYOXS.gif]
>
