From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lubelogger runs but several features (image & document uploads, authentication, etc.) are non-functional
Date: Tue, 13 Aug 2024 15:34:41 +0000
Message-ID: <333954.c2286548216@nixpkgs.nixlore.dev>
In-Reply-To: <333954@nixpkgs.nixlore.dev>
References: <333954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333954#issuecomment-2286548216
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I could, yeah, but the issue there is that then multiple instances of lubelogger would share the same state directory, which would be bad
