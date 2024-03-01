From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Fri, 01 Mar 2024 08:32:13 +0000
Message-ID: <292450.c1972742305@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1972742305
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess if it didn't have mysqld available during the initial migration (where it still tried to use mysqld) it may have blackholed some data without realizing? So when I tried with sqlite it already simply didn't have the data?

Also, interesting enough, this is limited to the mailboxes themselves -- the account configurations still persist (although they appear to be unable to connect for some reason).
