From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: `Failed to get an iterator for log entries: Logreader application only supports "file" log_type`
Date: Mon, 22 Apr 2024 13:43:13 +0000
Message-ID: <306003.c2069488821@nixpkgs.nixlore.dev>
In-Reply-To: <306003@nixpkgs.nixlore.dev>
References: <306003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306003#issuecomment-2069488821
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two options:

* switch the log type to `file` if you want to use the logreader application (allows you to read logs inside the Nextcloud admin panel)
* If you don't need that and want to get rid of the error from your admin panel, disable the logreader app.

Not much we can do about that. I think it's reasonable to have write stuff to the journal by default (which is the case for most services) and the app is featured, so enabled by default apparently.

I don't see anything actionable here, so I think this can be closed.
