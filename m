From: "nick4f42" <nick4f42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: julia.withPackages: git "detected dubious ownership in repository"
Date: Thu, 30 May 2024 15:46:46 +0000
Message-ID: <315890.c2140012071@nixpkgs.nixlore.dev>
In-Reply-To: <315890@nixpkgs.nixlore.dev>
References: <315890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315890#issuecomment-2140012071
X-GitHub-Login: nick4f42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect says 3130575f4f78e0b73cb34c7a57d4030d7f139d0b is the first bad commit.
