From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:37:50 +0000
Message-ID: <409306.c2897286813@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897286813
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this](https://www.gnu.org/software/gettext/manual/html_node/Charset-conversion.html), it would seem this has to match with the charset of the LC\_CTYPE of the locale in question.
