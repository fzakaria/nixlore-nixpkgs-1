From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq crash when copying blocks
Date: Mon, 22 Jan 2024 06:52:32 +0000
Message-ID: <282430.c1903366951@nixpkgs.nixlore.dev>
In-Reply-To: <282430@nixpkgs.nixlore.dev>
References: <282430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282430#issuecomment-1903366951
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built it with electron 27.2.3. Surprisingly, copying worked 4 times and i thought the update might have fixed the issue, but the next time i had the issue again. And from there on every time.

Then i have reverted electron to 27.1.3 (what upstream uses) and can confirm that i also have the issue with that. So it's **not caused by the different electron version**.

I tested again with our electron_27-bin (27.0.0) and copied 10 times without issue. So the issue seem to be in our compiled electron package.

I'm not involved in electron or javascript, so i can't look deeper into this.
