From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-latest: init at 132.0
Date: Thu, 31 Oct 2024 13:12:30 +0000
Message-ID: <352493.c2449812614@nixpkgs.nixlore.dev>
In-Reply-To: <352493@nixpkgs.nixlore.dev>
References: <352493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352493#issuecomment-2449812614
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can flip the state so that ESR is the default, of course. We probably need a -esr alias as well as an alias for non-esr (not sure what the name for this derivation would be. `thunderbird-latest`?)

@vcunat I probably miss some context here. What are the issues with non-ESR releases in your mind?

---

UPD: I guess what is meant is this note from the release notes: "Thunderbird version 132.0 is available for testing purposes only." This is indeed different from how Firefox branches are positioned. I will update to keep ESR default.
