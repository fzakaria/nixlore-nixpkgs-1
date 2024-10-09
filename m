From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 21:17:47 +0000
Message-ID: <347374.c2403445593@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2403445593
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. In that case it executes rsh instead, so it never finds ssh
because it isn't even attempting to find it.

On Wed, Oct 9, 2024, 3:14 PM Anderson Torres ***@***.***>
wrote:

> Let me ask:
>
> If I built CVS before your PR, and install both CVS and OpenSSH, then CVS
> will be unable to find SSH.
> Is this correct?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2403440559>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ADUECYWN6IN5TXXO5SBHMKLZ2WMDZAVCNFSM6AAAAABPTMGYDSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIMBTGQ2DANJVHE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
