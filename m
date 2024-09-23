From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Mon, 23 Sep 2024 11:21:04 +0000
Message-ID: <335665.c2367922729@nixpkgs.nixlore.dev>
In-Reply-To: <335665@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#issuecomment-2367922729
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted marking all of Darwin as broken. Scons itself needs patched, likely targeting staging.
