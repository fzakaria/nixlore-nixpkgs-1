From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 14:13:11 +0000
Message-ID: <306003.c2069601350@nixpkgs.nixlore.dev>
In-Reply-To: <306003@nixpkgs.nixlore.dev>
References: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2069601350
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand. I think the current defaults are great. Sad, that the
logreader app cannot read syslog.

I guess it is not possible to disable logreader when installing nextcloud,
if the log_type is not set to file, or something like this?

On Mon, 22 Apr 2024, 16.43 Maximilian Bosch, ***@***.***>
wrote:

> There are two options:
>
>    - switch the log type to file if you want to use the logreader
>    application (allows you to read logs inside the Nextcloud admin panel)
>    - If you don't need that and want to get rid of the error from your
>    admin panel, disable the logreader app.
>
> Not much we can do about that. I think it's reasonable to have write stuff
> to the journal by default (which is the case for most services) and the app
> is featured, so enabled by default apparently.
>
> I don't see anything actionable here, so I think this can be closed.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2069488821>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AASATXSNFCCMPTQKPNJFFXTY6UHYPAVCNFSM6AAAAABGSZO4QCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDANRZGQ4DQOBSGE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
