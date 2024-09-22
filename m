From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.9.4 -> 0.10.0
Date: Sun, 22 Sep 2024 10:16:09 +0000
Message-ID: <343677.c2366576257@nixpkgs.nixlore.dev>
In-Reply-To: <343677@nixpkgs.nixlore.dev>
References: <343677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343677#issuecomment-2366576257
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure:
```
       >
       >
       > failures:
       >     smtp::inbound::auth::auth
       >     smtp::inbound::vrfy::vrfy_expn
       >
       > test result: FAILED. 50 passed; 2 failed; 3 ignored; 0 measured; 17 filtered out; finished in 10.76s
```

(totally not missed that it said failure)
