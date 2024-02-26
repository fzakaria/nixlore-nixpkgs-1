From: "eownerdead" <eownerdead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: init at 16.2.0
Date: Mon, 26 Feb 2024 10:27:30 +0000
Message-ID: <285348.c1963786568@nixpkgs.nixlore.dev>
In-Reply-To: <285348@nixpkgs.nixlore.dev>
References: <285348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285348#issuecomment-1963786568
X-GitHub-Login: eownerdead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird We can add additional dependency by passing list to `withExtensions`.
So, probably `postcss-scss` can add like this.
Sorry for the very late response.
