From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniserve: 0.24.0 -> 0.25.0
Date: Sat, 20 Jan 2024 11:05:16 +0000
Message-ID: <279383.c1902066413@nixpkgs.nixlore.dev>
In-Reply-To: <279383@nixpkgs.nixlore.dev>
References: <279383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279383#issuecomment-1902066413
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests falied on darwin:
```
miniserve> test validate_printed_urls::case_2 ... FAILED
miniserve> test validate_printed_urls::case_1 ... FAILED
miniserve> test validate_printed_urls::case_5 ... FAILED
miniserve> test validate_printed_urls::case_7 ... FAILED
miniserve> test validate_printed_urls::case_6 ... FAILED
```
